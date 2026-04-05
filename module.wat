(module
  (type $t0 (func (param i32) (result f64)))
  (type $t1 (func))
  (type $t2 (func (param f64 f64) (result f64)))
  (type $t3 (func (param f64 i32) (result i32)))
  (type $t4 (func (param f64 f64 i32) (result f64)))
  (type $t5 (func (param f64) (result f64)))
  (type $t6 (func (param f64 i32) (result f64)))
  (type $t7 (func (param i32)))
  (type $t8 (func (result i32)))
  (func $_initialize (type $t1)
    nop)
  (func $sum (type $t0) (param $p0 i32) (result f64)
    (local $l1 i32) (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 f64)
    local.get $p0
    i32.const 0
    i32.le_s
    if $I0
      f64.const 0x0p+0 (;=0;)
      return
    end
    local.get $p0
    i32.const 7
    i32.and
    local.set $l2
    block $B1
      local.get $p0
      i32.const 8
      i32.ge_u
      if $I2
        local.get $p0
        i32.const 2147483640
        i32.and
        local.set $l4
        i32.const 0
        local.set $p0
        loop $L3
          local.get $l5
          local.get $l1
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 1
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 2
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 3
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 4
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 5
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 6
          i32.or
          f64.convert_i32_u
          f64.add
          local.get $l1
          i32.const 7
          i32.or
          f64.convert_i32_u
          f64.add
          local.set $l5
          local.get $l1
          i32.const 8
          i32.add
          local.set $l1
          local.get $p0
          i32.const 8
          i32.add
          local.tee $p0
          local.get $l4
          i32.ne
          br_if $L3
        end
        local.get $l2
        i32.eqz
        br_if $B1
      end
      loop $L4
        local.get $l5
        local.get $l1
        f64.convert_i32_u
        f64.add
        local.set $l5
        local.get $l1
        i32.const 1
        i32.add
        local.set $l1
        local.get $l3
        i32.const 1
        i32.add
        local.tee $l3
        local.get $l2
        i32.ne
        br_if $L4
      end
    end
    local.get $l5)
  (func $heavyMath (type $t0) (param $p0 i32) (result f64)
    (local $l1 f64) (local $l2 f64) (local $l3 f64) (local $l4 f64) (local $l5 f64) (local $l6 f64) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32)
    local.get $p0
    i32.const 0
    i32.gt_s
    if $I0
      loop $L1
        i32.const 0
        local.set $l7
        global.get $g0
        i32.const 16
        i32.sub
        local.tee $l8
        global.set $g0
        block $B2
          local.get $l10
          f64.convert_i32_u
          local.tee $l1
          i64.reinterpret_f64
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 2147483647
          i32.and
          local.tee $l9
          i32.const 1072243195
          i32.le_u
          if $I3
            local.get $l9
            i32.const 1045430272
            i32.lt_u
            br_if $B2
            local.get $l1
            f64.const 0x0p+0 (;=0;)
            i32.const 0
            call $f5
            local.set $l1
            br $B2
          end
          local.get $l9
          i32.const 2146435072
          i32.ge_u
          if $I4
            local.get $l1
            local.get $l1
            f64.sub
            local.set $l1
            br $B2
          end
          local.get $l1
          local.get $l8
          call $f4
          local.set $l9
          local.get $l8
          f64.load offset=8
          local.set $l1
          local.get $l8
          f64.load
          local.set $l2
          block $B5
            block $B6
              block $B7
                block $B8
                  local.get $l9
                  i32.const 3
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table $B7 $B6 $B5 $B8
                end
                local.get $l2
                local.get $l1
                i32.const 1
                call $f5
                local.set $l1
                br $B2
              end
              local.get $l2
              local.get $l1
              call $f3
              local.set $l1
              br $B2
            end
            local.get $l2
            local.get $l1
            i32.const 1
            call $f5
            f64.neg
            local.set $l1
            br $B2
          end
          local.get $l2
          local.get $l1
          call $f3
          f64.neg
          local.set $l1
        end
        local.get $l8
        i32.const 16
        i32.add
        global.set $g0
        loop $L9
          local.get $l7
          f64.convert_i32_u
          call $f6
          local.set $l2
          local.get $l7
          i32.const 1
          i32.add
          f64.convert_i32_u
          call $f6
          local.set $l4
          local.get $l7
          i32.const 2
          i32.add
          f64.convert_i32_u
          call $f6
          local.set $l5
          local.get $l7
          i32.const 3
          i32.add
          f64.convert_i32_u
          call $f6
          local.set $l6
          local.get $l1
          local.get $l7
          i32.const 4
          i32.add
          f64.convert_i32_u
          call $f6
          f64.mul
          local.get $l1
          local.get $l6
          f64.mul
          local.get $l1
          local.get $l5
          f64.mul
          local.get $l1
          local.get $l4
          f64.mul
          local.get $l1
          local.get $l2
          f64.mul
          local.get $l3
          f64.add
          f64.add
          f64.add
          f64.add
          f64.add
          local.set $l3
          local.get $l7
          i32.const 5
          i32.add
          local.tee $l7
          i32.const 1000
          i32.ne
          br_if $L9
        end
        local.get $l10
        i32.const 1
        i32.add
        local.tee $l10
        local.get $p0
        i32.ne
        br_if $L1
      end
    end
    local.get $l3)
  (func $f3 (type $t2) (param $p0 f64) (param $p1 f64) (result f64)
    (local $l2 f64) (local $l3 f64) (local $l4 f64)
    f64.const 0x1p+0 (;=1;)
    local.get $p0
    local.get $p0
    f64.mul
    local.tee $l2
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.tee $l3
    f64.sub
    local.tee $l4
    f64.const 0x1p+0 (;=1;)
    local.get $l4
    f64.sub
    local.get $l3
    f64.sub
    local.get $l2
    local.get $l2
    local.get $l2
    local.get $l2
    f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
    f64.mul
    f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
    f64.add
    f64.mul
    f64.const 0x1.555555555554cp-5 (;=0.0416667;)
    f64.add
    f64.mul
    local.get $l2
    local.get $l2
    f64.mul
    local.tee $l3
    local.get $l3
    f64.mul
    local.get $l2
    local.get $l2
    f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
    f64.mul
    f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
    f64.add
    f64.mul
    f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
    f64.add
    f64.mul
    f64.add
    f64.mul
    local.get $p0
    local.get $p1
    f64.mul
    f64.sub
    f64.add
    f64.add)
  (func $f4 (type $t3) (param $p0 f64) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32) (local $l7 i32) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 f64) (local $l21 f64) (local $l22 f64) (local $l23 f64) (local $l24 i64)
    global.get $g0
    i32.const 48
    i32.sub
    local.tee $l9
    global.set $g0
    block $B0
      block $B1
        block $B2
          local.get $p0
          i64.reinterpret_f64
          local.tee $l24
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee $l3
          i32.const 2147483647
          i32.and
          local.tee $l6
          i32.const 1074752122
          i32.le_u
          if $I3
            local.get $l3
            i32.const 1048575
            i32.and
            i32.const 598523
            i32.eq
            br_if $B2
            local.get $l6
            i32.const 1073928572
            i32.le_u
            if $I4
              local.get $l24
              i64.const 0
              i64.ge_s
              if $I5
                local.get $p1
                local.get $p0
                f64.const -0x1.921fb544p+0 (;=-1.5708;)
                f64.add
                local.tee $p0
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                local.tee $l20
                f64.store
                local.get $p1
                local.get $p0
                local.get $l20
                f64.sub
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                f64.store offset=8
                i32.const 1
                local.set $l3
                br $B0
              end
              local.get $p1
              local.get $p0
              f64.const 0x1.921fb544p+0 (;=1.5708;)
              f64.add
              local.tee $p0
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              local.tee $l20
              f64.store
              local.get $p1
              local.get $p0
              local.get $l20
              f64.sub
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              f64.store offset=8
              i32.const -1
              local.set $l3
              br $B0
            end
            local.get $l24
            i64.const 0
            i64.ge_s
            if $I6
              local.get $p1
              local.get $p0
              f64.const -0x1.921fb544p+1 (;=-3.14159;)
              f64.add
              local.tee $p0
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              local.tee $l20
              f64.store
              local.get $p1
              local.get $p0
              local.get $l20
              f64.sub
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              f64.store offset=8
              i32.const 2
              local.set $l3
              br $B0
            end
            local.get $p1
            local.get $p0
            f64.const 0x1.921fb544p+1 (;=3.14159;)
            f64.add
            local.tee $p0
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            local.tee $l20
            f64.store
            local.get $p1
            local.get $p0
            local.get $l20
            f64.sub
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            f64.store offset=8
            i32.const -2
            local.set $l3
            br $B0
          end
          local.get $l6
          i32.const 1075594811
          i32.le_u
          if $I7
            local.get $l6
            i32.const 1075183036
            i32.le_u
            if $I8
              local.get $l6
              i32.const 1074977148
              i32.eq
              br_if $B2
              local.get $l24
              i64.const 0
              i64.ge_s
              if $I9
                local.get $p1
                local.get $p0
                f64.const -0x1.2d97c7f3p+2 (;=-4.71239;)
                f64.add
                local.tee $p0
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                local.tee $l20
                f64.store
                local.get $p1
                local.get $p0
                local.get $l20
                f64.sub
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                f64.store offset=8
                i32.const 3
                local.set $l3
                br $B0
              end
              local.get $p1
              local.get $p0
              f64.const 0x1.2d97c7f3p+2 (;=4.71239;)
              f64.add
              local.tee $p0
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              local.tee $l20
              f64.store
              local.get $p1
              local.get $p0
              local.get $l20
              f64.sub
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              f64.store offset=8
              i32.const -3
              local.set $l3
              br $B0
            end
            local.get $l6
            i32.const 1075388923
            i32.eq
            br_if $B2
            local.get $l24
            i64.const 0
            i64.ge_s
            if $I10
              local.get $p1
              local.get $p0
              f64.const -0x1.921fb544p+2 (;=-6.28319;)
              f64.add
              local.tee $p0
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              local.tee $l20
              f64.store
              local.get $p1
              local.get $p0
              local.get $l20
              f64.sub
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              f64.store offset=8
              i32.const 4
              local.set $l3
              br $B0
            end
            local.get $p1
            local.get $p0
            f64.const 0x1.921fb544p+2 (;=6.28319;)
            f64.add
            local.tee $p0
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            local.tee $l20
            f64.store
            local.get $p1
            local.get $p0
            local.get $l20
            f64.sub
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            f64.store offset=8
            i32.const -4
            local.set $l3
            br $B0
          end
          local.get $l6
          i32.const 1094263290
          i32.gt_u
          br_if $B1
        end
        local.get $p0
        f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
        f64.mul
        f64.const 0x1.8p+52 (;=6.7554e+15;)
        f64.add
        f64.const -0x1.8p+52 (;=-6.7554e+15;)
        f64.add
        local.tee $l21
        i32.trunc_sat_f64_s
        local.set $l3
        block $B11
          local.get $p0
          local.get $l21
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.tee $l20
          local.get $l21
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.tee $l22
          f64.sub
          local.tee $l23
          f64.const -0x1.921fb54442d18p-1 (;=-0.785398;)
          f64.lt
          if $I12
            local.get $l3
            i32.const 1
            i32.sub
            local.set $l3
            local.get $l21
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee $l21
            f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
            f64.mul
            local.set $l22
            local.get $p0
            local.get $l21
            f64.const -0x1.921fb544p+0 (;=-1.5708;)
            f64.mul
            f64.add
            local.set $l20
            br $B11
          end
          local.get $l23
          f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
          f64.gt
          i32.eqz
          br_if $B11
          local.get $l3
          i32.const 1
          i32.add
          local.set $l3
          local.get $l21
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.tee $l21
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.set $l22
          local.get $p0
          local.get $l21
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.set $l20
        end
        local.get $p1
        local.get $l20
        local.get $l22
        f64.sub
        local.tee $p0
        f64.store
        block $B13
          local.get $l6
          i32.const 20
          i32.shr_u
          local.tee $l2
          local.get $p0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 17
          i32.lt_s
          br_if $B13
          local.get $p1
          local.get $l20
          local.get $l21
          f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
          f64.mul
          local.tee $p0
          f64.sub
          local.tee $l23
          local.get $l21
          f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
          f64.mul
          local.get $l20
          local.get $l23
          f64.sub
          local.get $p0
          f64.sub
          f64.sub
          local.tee $l22
          f64.sub
          local.tee $p0
          f64.store
          local.get $l2
          local.get $p0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 50
          i32.lt_s
          if $I14
            local.get $l23
            local.set $l20
            br $B13
          end
          local.get $p1
          local.get $l23
          local.get $l21
          f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
          f64.mul
          local.tee $p0
          f64.sub
          local.tee $l20
          local.get $l21
          f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
          f64.mul
          local.get $l23
          local.get $l20
          f64.sub
          local.get $p0
          f64.sub
          f64.sub
          local.tee $l22
          f64.sub
          local.tee $p0
          f64.store
        end
        local.get $p1
        local.get $l20
        local.get $p0
        f64.sub
        local.get $l22
        f64.sub
        f64.store offset=8
        br $B0
      end
      local.get $l6
      i32.const 2146435072
      i32.ge_u
      if $I15
        local.get $p1
        local.get $p0
        local.get $p0
        f64.sub
        local.tee $p0
        f64.store
        local.get $p1
        local.get $p0
        f64.store offset=8
        i32.const 0
        local.set $l3
        br $B0
      end
      local.get $l9
      i32.const 16
      i32.add
      local.tee $l3
      i32.const 8
      i32.or
      local.set $l4
      local.get $l24
      i64.const 4503599627370495
      i64.and
      i64.const 4710765210229538816
      i64.or
      f64.reinterpret_i64
      local.set $p0
      i32.const 1
      local.set $l2
      loop $L16
        local.get $l3
        local.get $p0
        i32.trunc_sat_f64_s
        f64.convert_i32_s
        local.tee $l20
        f64.store
        local.get $p0
        local.get $l20
        f64.sub
        f64.const 0x1p+24 (;=1.67772e+07;)
        f64.mul
        local.set $p0
        local.get $l2
        local.set $l8
        i32.const 0
        local.set $l2
        local.get $l4
        local.set $l3
        local.get $l8
        br_if $L16
      end
      local.get $l9
      local.get $p0
      f64.store offset=32
      i32.const 2
      local.set $l3
      loop $L17
        local.get $l3
        local.tee $l2
        i32.const 1
        i32.sub
        local.set $l3
        local.get $l9
        i32.const 16
        i32.add
        local.tee $l13
        local.get $l2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if $L17
      end
      i32.const 0
      local.set $l4
      global.get $g0
      i32.const 560
      i32.sub
      local.tee $l5
      global.set $g0
      local.get $l6
      i32.const 20
      i32.shr_u
      i32.const 1046
      i32.sub
      local.tee $l3
      i32.const 3
      i32.sub
      i32.const 24
      i32.div_s
      local.tee $l8
      i32.const 0
      local.get $l8
      i32.const 0
      i32.gt_s
      select
      local.tee $l7
      i32.const -24
      i32.mul
      local.get $l3
      i32.add
      local.set $l11
      i32.const 1028
      i32.load
      local.tee $l8
      local.get $l2
      i32.const 1
      i32.add
      local.tee $l14
      i32.const 1
      i32.sub
      local.tee $l10
      i32.add
      i32.const 0
      i32.ge_s
      if $I18
        local.get $l8
        local.get $l14
        i32.add
        local.set $l3
        local.get $l7
        local.get $l10
        i32.sub
        local.set $l2
        loop $L19
          local.get $l5
          i32.const 320
          i32.add
          local.get $l4
          i32.const 3
          i32.shl
          i32.add
          local.get $l2
          i32.const 0
          i32.lt_s
          if $I20 (result f64)
            f64.const 0x0p+0 (;=0;)
          else
            local.get $l2
            i32.const 2
            i32.shl
            i32.load offset=1040
            f64.convert_i32_s
          end
          f64.store
          local.get $l2
          i32.const 1
          i32.add
          local.set $l2
          local.get $l4
          i32.const 1
          i32.add
          local.tee $l4
          local.get $l3
          i32.ne
          br_if $L19
        end
      end
      local.get $l11
      i32.const 24
      i32.sub
      local.set $l6
      i32.const 0
      local.set $l3
      local.get $l8
      i32.const 0
      local.get $l8
      i32.const 0
      i32.gt_s
      select
      local.set $l4
      local.get $l14
      i32.const 0
      i32.le_s
      local.set $l12
      loop $L21
        block $B22
          local.get $l12
          if $I23
            f64.const 0x0p+0 (;=0;)
            local.set $p0
            br $B22
          end
          local.get $l3
          local.get $l10
          i32.add
          local.set $l15
          i32.const 0
          local.set $l2
          f64.const 0x0p+0 (;=0;)
          local.set $p0
          loop $L24
            local.get $l13
            local.get $l2
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.get $l5
            i32.const 320
            i32.add
            local.get $l15
            local.get $l2
            i32.sub
            i32.const 3
            i32.shl
            i32.add
            f64.load
            f64.mul
            local.get $p0
            f64.add
            local.set $p0
            local.get $l2
            i32.const 1
            i32.add
            local.tee $l2
            local.get $l14
            i32.ne
            br_if $L24
          end
        end
        local.get $l5
        local.get $l3
        i32.const 3
        i32.shl
        i32.add
        local.get $p0
        f64.store
        local.get $l3
        local.get $l4
        i32.eq
        local.set $l2
        local.get $l3
        i32.const 1
        i32.add
        local.set $l3
        local.get $l2
        i32.eqz
        br_if $L21
      end
      i32.const 47
      local.get $l11
      i32.sub
      local.set $l16
      i32.const 48
      local.get $l11
      i32.sub
      local.set $l15
      local.get $l7
      i32.const 2
      i32.shl
      i32.const 1040
      i32.add
      local.set $l17
      local.get $l8
      local.set $l3
      block $B25
        loop $L26
          local.get $l5
          local.get $l3
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.set $p0
          i32.const 0
          local.set $l2
          local.get $l3
          local.set $l4
          local.get $l3
          i32.const 0
          i32.gt_s
          if $I27
            loop $L28
              local.get $l5
              i32.const 480
              i32.add
              local.get $l2
              i32.const 2
              i32.shl
              i32.add
              local.get $p0
              f64.const 0x1p-24 (;=5.96046e-08;)
              f64.mul
              i32.trunc_sat_f64_s
              f64.convert_i32_s
              local.tee $l20
              f64.const -0x1p+24 (;=-1.67772e+07;)
              f64.mul
              local.get $p0
              f64.add
              i32.trunc_sat_f64_s
              i32.store
              local.get $l5
              local.get $l4
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              f64.load
              local.get $l20
              f64.add
              local.set $p0
              local.get $l4
              i32.const 1
              i32.sub
              local.set $l4
              local.get $l2
              i32.const 1
              i32.add
              local.tee $l2
              local.get $l3
              i32.ne
              br_if $L28
            end
          end
          local.get $p0
          local.get $l6
          call $f7
          local.tee $p0
          local.get $p0
          f64.const 0x1p-3 (;=0.125;)
          f64.mul
          f64.floor
          f64.const -0x1p+3 (;=-8;)
          f64.mul
          f64.add
          local.tee $p0
          local.get $p0
          i32.trunc_sat_f64_s
          local.tee $l12
          f64.convert_i32_s
          f64.sub
          local.set $p0
          block $B29
            block $B30
              block $B31
                block $B32 (result i32)
                  local.get $l6
                  i32.const 0
                  i32.le_s
                  local.tee $l18
                  i32.eqz
                  if $I33
                    local.get $l3
                    i32.const 2
                    i32.shl
                    local.get $l5
                    i32.add
                    local.tee $l2
                    local.get $l2
                    i32.load offset=476
                    local.tee $l2
                    local.get $l2
                    local.get $l15
                    i32.shr_s
                    local.tee $l2
                    local.get $l15
                    i32.shl
                    i32.sub
                    local.tee $l4
                    i32.store offset=476
                    local.get $l2
                    local.get $l12
                    i32.add
                    local.set $l12
                    local.get $l4
                    local.get $l16
                    i32.shr_s
                    br $B32
                  end
                  local.get $l6
                  br_if $B31
                  local.get $l3
                  i32.const 2
                  i32.shl
                  local.get $l5
                  i32.add
                  i32.load offset=476
                  i32.const 23
                  i32.shr_s
                end
                local.tee $l10
                i32.const 0
                i32.le_s
                br_if $B29
                br $B30
              end
              i32.const 2
              local.set $l10
              local.get $p0
              f64.const 0x1p-1 (;=0.5;)
              f64.ge
              br_if $B30
              i32.const 0
              local.set $l10
              br $B29
            end
            i32.const 0
            local.set $l2
            i32.const 0
            local.set $l7
            i32.const 1
            local.set $l4
            local.get $l3
            i32.const 0
            i32.gt_s
            if $I34
              loop $L35
                local.get $l5
                i32.const 480
                i32.add
                local.get $l2
                i32.const 2
                i32.shl
                i32.add
                local.tee $l19
                i32.load
                local.set $l4
                block $B36 (result i32)
                  block $B37
                    local.get $l19
                    local.get $l7
                    if $I38 (result i32)
                      i32.const 16777215
                    else
                      local.get $l4
                      i32.eqz
                      br_if $B37
                      i32.const 16777216
                    end
                    local.get $l4
                    i32.sub
                    i32.store
                    i32.const 1
                    local.set $l7
                    i32.const 0
                    br $B36
                  end
                  i32.const 0
                  local.set $l7
                  i32.const 1
                end
                local.set $l4
                local.get $l2
                i32.const 1
                i32.add
                local.tee $l2
                local.get $l3
                i32.ne
                br_if $L35
              end
            end
            block $B39
              local.get $l18
              br_if $B39
              i32.const 8388607
              local.set $l2
              block $B40
                block $B41
                  local.get $l6
                  i32.const 1
                  i32.sub
                  br_table $B40 $B41 $B39
                end
                i32.const 4194303
                local.set $l2
              end
              local.get $l3
              i32.const 2
              i32.shl
              local.get $l5
              i32.add
              local.tee $l7
              local.get $l7
              i32.load offset=476
              local.get $l2
              i32.and
              i32.store offset=476
            end
            local.get $l12
            i32.const 1
            i32.add
            local.set $l12
            local.get $l10
            i32.const 2
            i32.ne
            br_if $B29
            f64.const 0x1p+0 (;=1;)
            local.get $p0
            f64.sub
            local.set $p0
            i32.const 2
            local.set $l10
            local.get $l4
            br_if $B29
            local.get $p0
            f64.const 0x1p+0 (;=1;)
            local.get $l6
            call $f7
            f64.sub
            local.set $p0
          end
          local.get $p0
          f64.const 0x0p+0 (;=0;)
          f64.eq
          if $I42
            i32.const 0
            local.set $l4
            local.get $l3
            local.set $l2
            block $B43
              local.get $l3
              local.get $l8
              i32.le_s
              br_if $B43
              loop $L44
                local.get $l5
                i32.const 480
                i32.add
                local.get $l2
                i32.const 1
                i32.sub
                local.tee $l2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get $l4
                i32.or
                local.set $l4
                local.get $l2
                local.get $l8
                i32.gt_s
                br_if $L44
              end
              local.get $l4
              i32.eqz
              br_if $B43
              loop $L45
                local.get $l6
                i32.const 24
                i32.sub
                local.set $l6
                local.get $l5
                i32.const 480
                i32.add
                local.get $l3
                i32.const 1
                i32.sub
                local.tee $l3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if $L45
              end
              br $B25
            end
            i32.const 1
            local.set $l2
            loop $L46
              local.get $l2
              local.tee $l4
              i32.const 1
              i32.add
              local.set $l2
              local.get $l5
              i32.const 480
              i32.add
              local.get $l8
              local.get $l4
              i32.sub
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if $L46
            end
            local.get $l3
            local.get $l4
            i32.add
            local.set $l4
            loop $L47
              local.get $l5
              i32.const 320
              i32.add
              local.get $l3
              local.get $l14
              i32.add
              local.tee $l7
              i32.const 3
              i32.shl
              i32.add
              local.get $l17
              local.get $l3
              i32.const 1
              i32.add
              local.tee $l3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              f64.convert_i32_s
              f64.store
              i32.const 0
              local.set $l2
              f64.const 0x0p+0 (;=0;)
              local.set $p0
              local.get $l14
              i32.const 0
              i32.gt_s
              if $I48
                loop $L49
                  local.get $l13
                  local.get $l2
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.get $l5
                  i32.const 320
                  i32.add
                  local.get $l7
                  local.get $l2
                  i32.sub
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  local.get $p0
                  f64.add
                  local.set $p0
                  local.get $l2
                  i32.const 1
                  i32.add
                  local.tee $l2
                  local.get $l14
                  i32.ne
                  br_if $L49
                end
              end
              local.get $l5
              local.get $l3
              i32.const 3
              i32.shl
              i32.add
              local.get $p0
              f64.store
              local.get $l3
              local.get $l4
              i32.lt_s
              br_if $L47
            end
            local.get $l4
            local.set $l3
            br $L26
          end
        end
        block $B50
          local.get $p0
          i32.const 24
          local.get $l11
          i32.sub
          call $f7
          local.tee $p0
          f64.const 0x1p+24 (;=1.67772e+07;)
          f64.ge
          if $I51
            local.get $l5
            i32.const 480
            i32.add
            local.get $l3
            i32.const 2
            i32.shl
            i32.add
            local.get $p0
            f64.const 0x1p-24 (;=5.96046e-08;)
            f64.mul
            i32.trunc_sat_f64_s
            local.tee $l2
            f64.convert_i32_s
            f64.const -0x1p+24 (;=-1.67772e+07;)
            f64.mul
            local.get $p0
            f64.add
            i32.trunc_sat_f64_s
            i32.store
            local.get $l3
            i32.const 1
            i32.add
            local.set $l3
            local.get $l11
            local.set $l6
            br $B50
          end
          local.get $p0
          i32.trunc_sat_f64_s
          local.set $l2
        end
        local.get $l5
        i32.const 480
        i32.add
        local.get $l3
        i32.const 2
        i32.shl
        i32.add
        local.get $l2
        i32.store
      end
      f64.const 0x1p+0 (;=1;)
      local.get $l6
      call $f7
      local.set $p0
      local.get $l3
      i32.const 0
      i32.ge_s
      if $I52
        local.get $l3
        local.set $l2
        loop $L53
          local.get $l5
          local.get $l2
          local.tee $l4
          i32.const 3
          i32.shl
          i32.add
          local.get $p0
          local.get $l5
          i32.const 480
          i32.add
          local.get $l2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          f64.convert_i32_s
          f64.mul
          f64.store
          local.get $l2
          i32.const 1
          i32.sub
          local.set $l2
          local.get $p0
          f64.const 0x1p-24 (;=5.96046e-08;)
          f64.mul
          local.set $p0
          local.get $l4
          br_if $L53
        end
        local.get $l3
        local.set $l7
        loop $L54
          block $B55
            local.get $l8
            local.get $l3
            local.get $l7
            i32.sub
            local.tee $l4
            local.get $l4
            local.get $l8
            i32.gt_s
            select
            local.tee $l6
            i32.const 0
            i32.lt_s
            if $I56
              f64.const 0x0p+0 (;=0;)
              local.set $p0
              br $B55
            end
            local.get $l5
            local.get $l7
            i32.const 3
            i32.shl
            i32.add
            local.set $l11
            i32.const 0
            local.set $l2
            f64.const 0x0p+0 (;=0;)
            local.set $p0
            loop $L57
              local.get $l2
              i32.const 3
              i32.shl
              local.tee $l13
              f64.load offset=3808
              local.get $l11
              local.get $l13
              i32.add
              f64.load
              f64.mul
              local.get $p0
              f64.add
              local.set $p0
              local.get $l2
              local.get $l6
              i32.ne
              local.set $l13
              local.get $l2
              i32.const 1
              i32.add
              local.set $l2
              local.get $l13
              br_if $L57
            end
          end
          local.get $l5
          i32.const 160
          i32.add
          local.get $l4
          i32.const 3
          i32.shl
          i32.add
          local.get $p0
          f64.store
          local.get $l7
          i32.const 0
          i32.gt_s
          local.set $l2
          local.get $l7
          i32.const 1
          i32.sub
          local.set $l7
          local.get $l2
          br_if $L54
        end
      end
      f64.const 0x0p+0 (;=0;)
      local.set $p0
      local.get $l3
      i32.const 0
      i32.ge_s
      if $I58
        local.get $l3
        local.set $l2
        loop $L59
          local.get $l2
          local.tee $l4
          i32.const 1
          i32.sub
          local.set $l2
          local.get $p0
          local.get $l5
          i32.const 160
          i32.add
          local.get $l4
          i32.const 3
          i32.shl
          i32.add
          f64.load
          f64.add
          local.set $p0
          local.get $l4
          br_if $L59
        end
      end
      local.get $l9
      local.get $p0
      f64.neg
      local.get $p0
      local.get $l10
      select
      f64.store
      local.get $l5
      f64.load offset=160
      local.get $p0
      f64.sub
      local.set $p0
      i32.const 1
      local.set $l2
      local.get $l3
      i32.const 0
      i32.gt_s
      if $I60
        loop $L61
          local.get $p0
          local.get $l5
          i32.const 160
          i32.add
          local.get $l2
          i32.const 3
          i32.shl
          i32.add
          f64.load
          f64.add
          local.set $p0
          local.get $l2
          local.get $l3
          i32.ne
          local.set $l4
          local.get $l2
          i32.const 1
          i32.add
          local.set $l2
          local.get $l4
          br_if $L61
        end
      end
      local.get $l9
      local.get $p0
      f64.neg
      local.get $p0
      local.get $l10
      select
      f64.store offset=8
      local.get $l5
      i32.const 560
      i32.add
      global.set $g0
      local.get $l12
      i32.const 7
      i32.and
      local.set $l3
      local.get $l9
      f64.load
      local.set $p0
      local.get $l24
      i64.const 0
      i64.lt_s
      if $I62
        local.get $p1
        local.get $p0
        f64.neg
        f64.store
        local.get $p1
        local.get $l9
        f64.load offset=8
        f64.neg
        f64.store offset=8
        i32.const 0
        local.get $l3
        i32.sub
        local.set $l3
        br $B0
      end
      local.get $p1
      local.get $p0
      f64.store
      local.get $p1
      local.get $l9
      f64.load offset=8
      f64.store offset=8
    end
    local.get $l9
    i32.const 48
    i32.add
    global.set $g0
    local.get $l3)
  (func $f5 (type $t4) (param $p0 f64) (param $p1 f64) (param $p2 i32) (result f64)
    (local $l3 f64) (local $l4 f64) (local $l5 f64)
    local.get $p0
    local.get $p0
    f64.mul
    local.tee $l3
    local.get $l3
    local.get $l3
    f64.mul
    f64.mul
    local.get $l3
    f64.const 0x1.5d93a5acfd57cp-33 (;=1.58969e-10;)
    f64.mul
    f64.const -0x1.ae5e68a2b9cebp-26 (;=-2.50508e-08;)
    f64.add
    f64.mul
    local.get $l3
    local.get $l3
    f64.const 0x1.71de357b1fe7dp-19 (;=2.75573e-06;)
    f64.mul
    f64.const -0x1.a01a019c161d5p-13 (;=-0.000198413;)
    f64.add
    f64.mul
    f64.const 0x1.111111110f8a6p-7 (;=0.00833333;)
    f64.add
    f64.add
    local.set $l5
    local.get $p0
    local.get $l3
    f64.mul
    local.set $l4
    local.get $p2
    i32.eqz
    if $I0
      local.get $l4
      local.get $l3
      local.get $l5
      f64.mul
      f64.const -0x1.5555555555549p-3 (;=-0.166667;)
      f64.add
      f64.mul
      local.get $p0
      f64.add
      return
    end
    local.get $p0
    local.get $l3
    local.get $p1
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.get $l4
    local.get $l5
    f64.mul
    f64.sub
    f64.mul
    local.get $p1
    f64.sub
    local.get $l4
    f64.const 0x1.5555555555549p-3 (;=0.166667;)
    f64.mul
    f64.add
    f64.sub)
  (func $f6 (type $t5) (param $p0 f64) (result f64)
    (local $l1 f64) (local $l2 i32) (local $l3 i32)
    global.get $g0
    i32.const 16
    i32.sub
    local.tee $l2
    global.set $g0
    block $B0 (result f64)
      local.get $p0
      i64.reinterpret_f64
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2147483647
      i32.and
      local.tee $l3
      i32.const 1072243195
      i32.le_u
      if $I1
        f64.const 0x1p+0 (;=1;)
        local.get $l3
        i32.const 1044816030
        i32.lt_u
        br_if $B0
        drop
        local.get $p0
        f64.const 0x0p+0 (;=0;)
        call $f3
        br $B0
      end
      local.get $p0
      local.get $p0
      f64.sub
      local.get $l3
      i32.const 2146435072
      i32.ge_u
      br_if $B0
      drop
      local.get $p0
      local.get $l2
      call $f4
      local.set $l3
      local.get $l2
      f64.load offset=8
      local.set $p0
      local.get $l2
      f64.load
      local.set $l1
      block $B2
        block $B3
          block $B4
            block $B5
              local.get $l3
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table $B4 $B3 $B2 $B5
            end
            local.get $l1
            local.get $p0
            call $f3
            br $B0
          end
          local.get $l1
          local.get $p0
          i32.const 1
          call $f5
          f64.neg
          br $B0
        end
        local.get $l1
        local.get $p0
        call $f3
        f64.neg
        br $B0
      end
      local.get $l1
      local.get $p0
      i32.const 1
      call $f5
    end
    local.set $l1
    local.get $l2
    i32.const 16
    i32.add
    global.set $g0
    local.get $l1)
  (func $f7 (type $t6) (param $p0 f64) (param $p1 i32) (result f64)
    block $B0
      local.get $p1
      i32.const 1024
      i32.ge_s
      if $I1
        local.get $p0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set $p0
        local.get $p1
        i32.const 2047
        i32.lt_u
        if $I2
          local.get $p1
          i32.const 1023
          i32.sub
          local.set $p1
          br $B0
        end
        local.get $p0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set $p0
        i32.const 3069
        local.get $p1
        local.get $p1
        i32.const 3069
        i32.ge_u
        select
        i32.const 2046
        i32.sub
        local.set $p1
        br $B0
      end
      local.get $p1
      i32.const -1023
      i32.gt_s
      br_if $B0
      local.get $p0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set $p0
      local.get $p1
      i32.const -1992
      i32.gt_u
      if $I3
        local.get $p1
        i32.const 969
        i32.add
        local.set $p1
        br $B0
      end
      local.get $p0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set $p0
      i32.const -2960
      local.get $p1
      local.get $p1
      i32.const -2960
      i32.le_u
      select
      i32.const 1938
      i32.add
      local.set $p1
    end
    local.get $p0
    local.get $p1
    i32.const 1023
    i32.add
    i64.extend_i32_u
    i64.const 52
    i64.shl
    f64.reinterpret_i64
    f64.mul)
  (func $_emscripten_stack_restore (type $t7) (param $p0 i32)
    local.get $p0
    global.set $g0)
  (func $emscripten_stack_get_current (type $t8) (result i32)
    global.get $g0)
  (table $__indirect_function_table 2 2 funcref)
  (memory $memory 258 258)
  (global $g0 (mut i32) (i32.const 69408))
  (export "memory" (memory 0))
  (export "sum" (func $sum))
  (export "heavyMath" (func $heavyMath))
  (export "__indirect_function_table" (table 0))
  (export "_initialize" (func $_initialize))
  (export "_emscripten_stack_restore" (func $_emscripten_stack_restore))
  (export "emscripten_stack_get_current" (func $emscripten_stack_get_current))
  (elem $e0 (i32.const 1) $_initialize)
  (data $d0 (i32.const 1024) "\03\00\00\00\04\00\00\00\04\00\00\00\06\00\00\00\83\f9\a2\00DNn\00\fc)\15\00\d1W'\00\dd4\f5\00b\db\c0\00<\99\95\00A\90C\00cQ\fe\00\bb\de\ab\00\b7a\c5\00:n$\00\d2MB\00I\06\e0\00\09\ea.\00\1c\92\d1\00\eb\1d\fe\00)\b1\1c\00\e8>\a7\00\f55\82\00D\bb.\00\9c\e9\84\00\b4&p\00A~_\00\d6\919\00S\839\00\9c\f49\00\8b_\84\00(\f9\bd\00\f8\1f;\00\de\ff\97\00\0f\98\05\00\11/\ef\00\0aZ\8b\00m\1fm\00\cf~6\00\09\cb'\00FO\b7\00\9ef?\00-\ea_\00\ba'u\00\e5\eb\c7\00={\f1\00\f79\07\00\92R\8a\00\fbk\ea\00\1f\b1_\00\08]\8d\000\03V\00{\fcF\00\f0\abk\00 \bc\cf\006\f4\9a\00\e3\a9\1d\00^a\91\00\08\1b\e6\00\85\99e\00\a0\14_\00\8d@h\00\80\d8\ff\00'sM\00\06\061\00\caV\15\00\c9\a8s\00{\e2`\00k\8c\c0\00\19\c4G\00\cdg\c3\00\09\e8\dc\00Y\83*\00\8bv\c4\00\a6\1c\96\00D\af\dd\00\19W\d1\00\a5>\05\00\05\07\ff\003~?\00\c22\e8\00\98O\de\00\bb}2\00&=\c3\00\1ek\ef\00\9f\f8^\005\1f:\00\7f\f2\ca\00\f1\87\1d\00|\90!\00j$|\00\d5n\fa\000-w\00\15;C\00\b5\14\c6\00\c3\19\9d\00\ad\c4\c2\00,MA\00\0c\00]\00\86}F\00\e3q-\00\9b\c6\9a\003b\00\00\b4\d2|\00\b4\a7\97\007U\d5\00\d7>\f6\00\a3\10\18\00Mv\fc\00d\9d*\00p\d7\ab\00c|\f8\00z\b0W\00\17\15\e7\00\c0IV\00;\d6\d9\00\a7\848\00$#\cb\00\d6\8aw\00ZT#\00\00\1f\b9\00\f1\0a\1b\00\19\ce\df\00\9f1\ff\00f\1ej\00\99Wa\00\ac\fbG\00~\7f\d8\00\22e\b7\002\e8\89\00\e6\bf`\00\ef\c4\cd\00l6\09\00]?\d4\00\16\de\d7\00X;\de\00\de\9b\92\00\d2\22(\00(\86\e8\00\e2XM\00\c6\ca2\00\08\e3\16\00\e0}\cb\00\17\c0P\00\f3\1d\a7\00\18\e0[\00.\134\00\83\12b\00\83H\01\00\f5\8e[\00\ad\b0\7f\00\1e\e9\f2\00HJC\00\10g\d3\00\aa\dd\d8\00\ae_B\00ja\ce\00\0a(\a4\00\d3\99\b4\00\06\a6\f2\00\5cw\7f\00\a3\c2\83\00a<\88\00\8asx\00\af\8cZ\00o\d7\bd\00-\a6c\00\f4\bf\cb\00\8d\81\ef\00&\c1g\00U\caE\00\ca\d96\00(\a8\d2\00\c2a\8d\00\12\c9w\00\04&\14\00\12F\9b\00\c4Y\c4\00\c8\c5D\00M\b2\91\00\00\17\f3\00\d4C\ad\00)I\e5\00\fd\d5\10\00\00\be\fc\00\1e\94\cc\00p\ce\ee\00\13>\f5\00\ec\f1\80\00\b3\e7\c3\00\c7\f8(\00\93\05\94\00\c1q>\00.\09\b3\00\0bE\f3\00\88\12\9c\00\ab {\00.\b5\9f\00G\92\c2\00{2/\00\0cUm\00r\a7\90\00k\e7\1f\001\cb\96\00y\16J\00Ay\e2\00\f4\df\89\00\e8\94\97\00\e2\e6\84\00\991\97\00\88\edk\00__6\00\bb\fd\0e\00H\9a\b4\00g\a4l\00qrB\00\8d]2\00\9f\15\b8\00\bc\e5\09\00\8d1%\00\f7t9\000\05\1c\00\0d\0c\01\00K\08h\00,\eeX\00G\aa\90\00t\e7\02\00\bd\d6$\00\f7}\a6\00nHr\00\9f\16\ef\00\8e\94\a6\00\b4\91\f6\00\d1SQ\00\cf\0a\f2\00 \983\00\f5K~\00\b2ch\00\dd>_\00@]\03\00\85\89\7f\00UR)\007d\c0\00m\d8\10\002H2\00[Lu\00Nq\d4\00ETn\00\0b\09\c1\00*\f5i\00\14f\d5\00'\07\9d\00]\04P\00\b4;\db\00\eav\c5\00\87\f9\17\00Ik}\00\1d'\ba\00\96i)\00\c6\cc\ac\00\ad\14T\00\90\e2j\00\88\d9\89\00,rP\00\04\a4\be\00w\07\94\00\f30p\00\00\fc'\00\eaq\a8\00f\c2I\00d\e0=\00\97\dd\83\00\a3?\97\00C\94\fd\00\0d\86\8c\001A\de\00\929\9d\00\ddp\8c\00\17\b7\e7\00\08\df;\00\157+\00\5c\80\a0\00Z\80\93\00\10\11\92\00\0f\e8\d8\00l\80\af\00\db\ffK\008\90\0f\00Y\18v\00b\a5\15\00a\cb\bb\00\c7\89\b9\00\10@\bd\00\d2\f2\04\00Iu'\00\eb\b6\f6\00\db\22\bb\00\0a\14\aa\00\89&/\00d\83v\00\09;3\00\0e\94\1a\00Q:\aa\00\1d\a3\c2\00\af\ed\ae\00\5c&\12\00m\c2M\00-z\9c\00\c0V\97\00\03?\83\00\09\f0\f6\00+@\8c\00m1\99\009\b4\07\00\0c \15\00\d8\c3[\00\f5\92\c4\00\c6\adK\00N\ca\a5\00\a77\cd\00\e6\a96\00\ab\92\94\00\ddBh\00\19c\de\00v\8c\ef\00h\8bR\00\fc\db7\00\ae\a1\ab\00\df\151\00\00\ae\a1\00\0c\fb\da\00dMf\00\ed\05\b7\00)e0\00WV\bf\00G\ff:\00j\f9\b9\00u\be\f3\00(\93\df\00\ab\800\00f\8c\f6\00\04\cb\15\00\fa\22\06\00\d9\e4\1d\00=\b3\a4\00W\1b\8f\006\cd\09\00NB\e9\00\13\be\a4\003#\b5\00\f0\aa\1a\00Oe\a8\00\d2\c1\a5\00\0b?\0f\00[x\cd\00#\f9v\00{\8b\04\00\89\17r\00\c6\a6S\00on\e2\00\ef\eb\00\00\9bJX\00\c4\da\b7\00\aaf\ba\00v\cf\cf\00\d1\02\1d\00\b1\f1-\00\8c\99\c1\00\c3\adw\00\86H\da\00\f7]\a0\00\c6\80\f4\00\ac\f0/\00\dd\ec\9a\00?\5c\bc\00\d0\dem\00\90\c7\1f\00*\db\b6\00\a3%:\00\00\af\9a\00\adS\93\00\b6W\04\00)-\b4\00K\80~\00\da\07\a7\00v\aa\0e\00{Y\a1\00\16\12*\00\dc\b7-\00\fa\e5\fd\00\89\db\fe\00\89\be\fd\00\e4vl\00\06\a9\fc\00>\80p\00\85n\15\00\fd\87\ff\00(>\07\00ag3\00*\18\86\00M\bd\ea\00\b3\e7\af\00\8fmn\00\95g9\001\bf[\00\84\d7H\000\df\16\00\c7-C\00%a5\00\c9p\ce\000\cb\b8\00\bfl\fd\00\a4\00\a2\00\05l\e4\00Z\dd\a0\00!oG\00b\12\d2\00\b9\5c\84\00paI\00kV\e0\00\99R\01\00PU7\00\1e\d5\b7\003\f1\c4\00\13n_\00]0\e4\00\85.\a9\00\1d\b2\c3\00\a126\00\08\b7\a4\00\ea\b1\d4\00\16\f7!\00\8fi\e4\00'\ffw\00\0c\03\80\00\8d@-\00O\cd\a0\00 \a5\99\00\b3\a2\d3\00/]\0a\00\b4\f9B\00\11\da\cb\00}\be\d0\00\9b\db\c1\00\ab\17\bd\00\ca\a2\81\00\08j\5c\00.U\17\00'\00U\00\7f\14\f0\00\e1\07\86\00\14\0bd\00\96A\8d\00\87\be\de\00\da\fd*\00k%\b6\00{\894\00\05\f3\fe\00\b9\bf\9e\00hjO\00J*\a8\00O\c4Z\00-\f8\bc\00\d7Z\98\00\f4\c7\95\00\0dM\8d\00 :\a6\00\a4W_\00\14?\b1\00\808\95\00\cc \01\00q\dd\86\00\c9\de\b6\00\bf`\f5\00Me\11\00\01\07k\00\8c\b0\ac\00\b2\c0\d0\00QUH\00\1e\fb\0e\00\95r\c3\00\a3\06;\00\c0@5\00\06\dc{\00\e0E\cc\00N)\fa\00\d6\ca\c8\00\e8\f3A\00|d\de\00\9bd\d8\00\d9\be1\00\a4\97\c3\00wX\d4\00i\e3\c5\00\f0\da\13\00\ba:<\00F\18F\00Uu_\00\d2\bd\f5\00n\92\c6\00\ac.]\00\0eD\ed\00\1c>B\00a\c4\87\00)\fd\e9\00\e7\d6\f3\00\22|\ca\00o\915\00\08\e0\c5\00\ff\d7\8d\00nj\e2\00\b0\fd\c6\00\93\08\c1\00|]t\00k\ad\b2\00\cdn\9d\00>r{\00\c6\11j\00\f7\cf\a9\00)s\df\00\b5\c9\ba\00\b7\00Q\00\e2\b2\0d\00t\ba$\00\e5}`\00t\d8\8a\00\0d\15,\00\81\18\0c\00~f\94\00\01)\16\00\9fzv\00\fd\fd\be\00VE\ef\00\d9~6\00\ec\d9\13\00\8b\ba\b9\00\c4\97\fc\001\a8'\00\f1n\c3\00\94\c56\00\d8\a8V\00\b4\a8\b5\00\cf\cc\0e\00\12\89-\00oW4\00,V\89\00\99\ce\e3\00\d6 \b9\00k^\aa\00>*\9c\00\11_\cc\00\fd\0bJ\00\e1\f4\fb\00\8e;m\00\e2\86,\00\e9\d4\84\00\fc\b4\a9\00\ef\ee\d1\00.5\c9\00/9a\008!D\00\1b\d9\c8\00\81\fc\0a\00\fbJj\00/\1c\d8\00S\b4\84\00N\99\8c\00T\22\cc\00*U\dc\00\c0\c6\d6\00\0b\19\96\00\1ap\b8\00i\95d\00&Z`\00?R\ee\00\7f\11\0f\00\f4\b5\11\00\fc\cb\f5\004\bc-\004\bc\ee\00\e8]\cc\00\dd^`\00g\8e\9b\00\923\ef\00\c9\17\b8\00aX\9b\00\e1W\bc\00Q\83\c6\00\d8>\10\00\ddqH\00-\1c\dd\00\af\18\a1\00!,F\00Y\f3\d7\00\d9z\98\00\9eT\c0\00O\86\fa\00V\06\fc\00\e5y\ae\00\89\226\008\ad\22\00g\93\dc\00U\e8\aa\00\82&8\00\ca\e7\9b\00Q\0d\a4\00\993\b1\00\a9\d7\0e\00i\05H\00e\b2\f0\00\7f\88\a7\00\88L\97\00\f9\d16\00!\92\b3\00{\82J\00\98\cf!\00@\9f\dc\00\dcGU\00\e1t:\00g\ebB\00\fe\9d\df\00^\d4_\00{g\a4\00\ba\acz\00U\f6\a2\00+\88#\00A\baU\00Yn\08\00!*\86\009G\83\00\89\e3\e6\00\e5\9e\d4\00I\fb@\00\ffV\e9\00\1c\0f\ca\00\c5Y\8a\00\94\fa+\00\d3\c1\c5\00\0f\c5\cf\00\dbZ\ae\00G\c5\86\00\85Cb\00!\86;\00,y\94\00\10a\87\00*L{\00\80,\1a\00C\bf\12\00\88&\90\00x<\89\00\a8\c4\e4\00\e5\db{\00\c4:\c2\00&\f4\ea\00\f7g\8a\00\0d\92\bf\00e\a3+\00=\93\b1\00\bd|\0b\00\a4Q\dc\00'\ddc\00i\e1\dd\00\9a\94\19\00\a8)\95\00h\ce(\00\09\ed\b4\00D\9f \00N\98\ca\00p\82c\00~|#\00\0f\b92\00\a7\f5\8e\00\14V\e7\00!\f1\08\00\b5\9d*\00o~M\00\a5\19Q\00\b5\f9\ab\00\82\df\d6\00\96\dda\00\166\02\00\c4:\9f\00\83\a2\a1\00r\edm\009\8dz\00\82\b8\a9\00k2\5c\00F'[\00\004\ed\00\d2\00w\00\fc\f4U\00\01YM\00\e0q\80")
  (data $d1 (i32.const 3811) "@\fb!\f9?\00\00\00\00-Dt>\00\00\00\80\98F\f8<\00\00\00`Q\ccx;\00\00\00\80\83\1b\f09\00\00\00@ %z8\00\00\00\80\22\82\e36\00\00\00\00\1d\f3i5"))
