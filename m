Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463771;
	b=iHLTDtBpYqQ6GcfmiNTQMHwgqIsLKU3xnQ5VQaDTh3QA5a78gIo/gvUWF6zppdOfx57W
	 onnEoDJBRrLZqHnc9IP4KbIOzOqkpjZlYmmVg8D1LJDsex5XNcgL9LjXFvBN1wI4jMDFA
	 VQfgF6oElsZ2//+adEfgR5OxiO7IFfCApmP+t9yH1kwEaRbVxsmyVgkhzjuywz0GDfxFI
	 +CyqkpXxXNVHt8hfWBB73jzg4IM/o/4azrx38wxb04nM/vPBmjUydv70OrZcd7VOm1ksL
	 2DqVnk72jLjqymgi7nGNC7ED/lnaRCdCaUzF2c7F+v69MxTFXxXUQebk2b2iue5S44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463771;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=8LkDNAxvtevZNU3ZGOnwf+szwBlC1GTcoUpNtfLyJFE=;
	b=IEkBCsocdLh/15b9UuGcZXdzmX88m8i56bWrMf9lBVPlZjmOjm5cK+GChIjj7+MWrrW4
	 3Y4Dlx60Lh4qraW9zeSJGV7oJzxwzDUBRUZbfDa12vOGYr4a9RjN4yogWbaQHSk8rAWSv
	 LvfXA4TLFiQ7mdvP8psdu5h8bgZe9H2gSpK2QwH4DBTeHJkGydkz11Pyb13wkNTXoTbzj
	 GAOjZzh0IUVe3JJawJJgqfZLcyfyWN6V0FsOWpmeDSzpMNouyufEwBRYYxGpIiUyi3gF+
	 zhTMm80CjHbIT+s8eHj5+SpwSj3lJkKWs/VCwVI4KTLngG7bxMB0OoexwcAtkZGeJzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1GG5ltx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBAD606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1GG5ltx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971861F000D9;
	Mon, 28 Dec 2026 13:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798463770;
	bh=8LkDNAxvtevZNU3ZGOnwf+szwBlC1GTcoUpNtfLyJFE=;
	h=Date:From:To:Cc:Subject;
	b=O1GG5ltxmql1zbtRdDEHZXOMLJTTv4x6uNdd0PRC4sv4npzNCt0se91BUU6xL0S+0
	 D1ZXgzkmbHBd8OMi7Wlwg+muzMzOculGkaKNgRK9YBS3BGHwsl2jcBzjT1ETjbhUn1
	 RZfTC/TcqBVeVrbC1WToDZhifXshcToUbDgF/q+8=
Date: Mon, 28 Dec 2026 14:16:43 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] Char/Misc/IIO driver changes for 7.5-rc1
Message-ID: <azJhO2yF7pV5nz-l@kroah.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit c283b6cbdd9cc1c8e658d629297abf7a8a309273:

  Merge tag 'char-misc-7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc (2026-12-11 08:53:59 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.5-rc1

for you to fetch changes up to 56eb0eec6fcfae309096f144903b85a7923352bd:

  misc: microchip: pci1xxxx: use a raw spinlock for GPIO IRQs (2026-12-18 08:45:00 +0100)

----------------------------------------------------------------
Char/Misc/IIO and other driver subsystem updates for 7.5-rc1

Here is the big set of char, misc, iio, interconnect, and other small
driver subsystem updates for 7.5-rc1.  Lots of little stuff in here,
highlights are:
  - Usual huge set of IIO driver updates, fixes, and device tree
    additions
  - interconnect driver updates
  - issei driver updates
  - mei driver updates
  - fastrpc driver updates (hopefully this one will go away "soon" with
    the rewrite to the accel subsystem api instead)
  - nvmem driver updates
  - spmi driver updates
  - huge set of nitro enclaves driver updates and changes.  Might have
    some conflicts with the -mm tree but everything seems to build
    properly here so far for me
  - w1 driver updates and fixes
  - zlib maintainership and start to sync with upstream changes, more to
    come in the next kernel release, but this is a good start.
  - lots of other minor driver fixes and updates as well

All of these have been in linux-next for a while with no reported issues

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Aamir Ahmed (1):
      interconnect: mediatek: Assign .num_nodes before accessing .nodes

Abdelnasser Hussein (4):
      iio: adc: ad7606: use EXPORT_NS_GPL_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr()
      staging: iio: adt7316: use kstrtobool() for sysfs boolean parsing
      staging: iio: addac: adt7316: sort headers alphabetically
      staging: iio: addac: adt7316: replace kernel.h with explicit headers

Abel Vesa (4):
      spmi: pmic-arb: Fix the driver data used by non-data commands
      spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
      MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
      MAINTAINERS: Update the SPMI subsystem git tree

Adhyansh Verma (4):
      rust_binderfs: fix minor number leak on binder-control creation failure
      rust_binder: fix process leak on proc file creation failure
      rust_binder: return ENOMEM on shrinker allocation failure
      rust_binder: return EINVAL on freeze for nonexistent PID

Adi Kadušić (3):
      iio: light: stk3310: replace sprintf() with safer sysfs_emit()
      iio: adc: ad_sigma_delta: use __free(kfree) for temporary buffers
      iio: adc: ad7768-1: check the filter index in ad7768_get_filter_type_attr()

Adrian Ng Ho Yin (1):
      firmware: stratix10-svc: bound FPGA buffer claim polling

Aidan MacDonald (1):
      dt-bindings: iio: adc: axp209: Add AXP192 compatible

Akhilesh Patil (1):
      MAINTAINERS: Update Akhilesh Patil Email address

Akshat Rawat (1):
      iio: adc: rockchip_saradc: disable vref on resume failure

Alexander Graf (63):
      MAINTAINERS: Take over the Nitro Enclaves driver
      nitro_enclaves: Release the reference on a rejected region page
      nitro_enclaves: Request write access to enclave memory regions
      nitro_enclaves: Split freeing the slot from freeing the enclave
      nitro_enclaves: Ignore the reply of a failed slot info command
      nitro_enclaves: Retry a command the device asks us to retry
      nitro_enclaves: Stop sending commands to a broken device
      nitro_enclaves: Set up the device state before requesting its interrupts
      nitro_enclaves: Online and offline pool CPUs with no pool lock held
      nitro_enclaves: Wait for file operations before unbinding the PCI device
      nitro_enclaves: Let the region tracking arrays fall back to vmalloc
      nitro_enclaves: Do not return enclave threads to a replaced CPU pool
      nitro_enclaves: Do not report a torn down CPU pool as set
      nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
      nitro_enclaves: Put the CPU pool back when the new CPU list is refused
      nitro_enclaves: Initialise the CPU pool mutex statically
      nitro_enclaves: Free the CPU pool when driver registration fails
      nitro_enclaves: Free the CPU pool that ne_exit() does not see
      nitro_enclaves: Build the boot-time CPU pool once the CPUs are online
      nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
      nitro_enclaves: Let 32-bit processes use the ioctl interface
      nitro_enclaves: Index CPU pool cores by sibling mask
      nitro_enclaves: Time the wait for the device to turn off by the clock
      nitro_enclaves: Allow the CPU pool to span NUMA nodes
      nitro_enclaves: Add NE_ADD_ANY_VCPU
      nitro_enclaves: Expose CPU pool state under sysfs
      nitro_enclaves: Document multi-NUMA CPU pools
      dma-contiguous: add dma_get_numa_cma_area() accessor
      nitro_enclaves: Add NE_ALLOC_MEMORY ioctl
      nitro_enclaves: Add NE_MEMORY_SHARED
      nitro_enclaves: Add NE_ADD_MEMORY_REGION
      nitro_enclaves: Document the memory pool
      nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word
      nitro_enclaves: Add NE_ENCLAVE_PCIE_MODE launch flag
      nitro_enclaves: Name the device's error codes in the UAPI header
      nitro_enclaves: Log a reached device limit at info level
      nitro_enclaves: Add NE_SET_INFO_PAGE
      nitro_enclaves: Document the info page in the memory pool
      nitro_enclaves: Turn the command reply into a per-command union
      nitro_enclaves: Add the slot pool donation commands
      nitro_enclaves: Donate memory for the slot pool
      nitro_enclaves: Add the slot pool growth commands
      nitro_enclaves: Add a helper to grow the slot pool
      nitro_enclaves: Document the slot pool
      nitro_enclaves: Expose slot pool state under sysfs
      nitro_enclaves: Add the device add command
      nitro_enclaves: Add NE_ADD_DEVICE
      nitro_enclaves: Read the interrupt multiplexer geometry at probe
      nitro_enclaves: Donate a bitmap page per multiplexed vector
      nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings
      nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
      nitro_enclaves: Report the device's info notification
      nitro_enclaves: Count multiplexed interrupts under debugfs
      nitro_enclaves: Map the doorbell window at probe
      nitro_enclaves: Add NE_SET_VRING_CALL
      nitro_enclaves: Assert the layout of the ioctl argument structs
      nitro_enclaves: Pass on the Nitro Sandbox launch flags
      nitro_enclaves: Add NE_ENCLAVE_DIRECT_MODE
      nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE
      nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE
      nitro_enclaves: Add NE_GET_CAPS
      nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
      nitro_enclaves: Document the driver side of Nitro Sandboxes

Alexander Sverdlin (1):
      extcon: ptn5150: Avoid IRQ vs probe race and drop mutex

Alexander Usyskin (16):
      mei: bail out if no matching hbm request found
      mei: avoid reuse client on bus for vtag
      mei: stop rescan work before bus cleanup
      mei: csc: add reset_prepare() and reset_done()
      mei: bus: speed up firmware version retrieval
      mei: csc: avoid double disable on error promotion
      mei: csc: enable long hw ready timeout
      mei: check state after reset under lock
      mei: release devices on bus before reset
      mei: mark driver as resetting early
      mei: bus: do not enable when not ready
      mei: me: Revert "mei: me: add adler lake point LP DID"
      issei: stabilize power-down state during event processing
      issei: add runtime PM support
      issei: add per-client DMA buffer allocation
      issei: add an in-kernel client interface

Alexey Klimov (3):
      dt-bindings: iio: adc: samsung,exynos: Add Exynos850 compatible
      iio: adc: exynos_adc: add ->read_value() callback
      iio: adc: exynos_adc: add Exynos850 support

Alice Ryhl (1):
      rust_binder: check VMA bounds before calling zap_vma_range()

Amir Atef (1):
      staging: iio: frequency: ad9834: use guard(mutex)

Amit Kumar Mahapatra (3):
      iio: adc: versal-sysmon: fix race in interrupt teardown
      iio: adc: versal-sysmon: validate temperature hysteresis
      MAINTAINERS: update Versal SysMon maintainers

Anandu Krishnan E (1):
      misc: fastrpc: map ADSP remote heap into remoteproc IOMMU domain

Andrei Rusu de Castro (1):
      mei: allocate client DMA buffers on the parent device

Andrei Stancovici (4):
      dt-bindings: iio: adc: lltc,ltc2497: add LTC2493 support
      iio: adc: ltc2497: add FA/FB line-frequency rejection selection
      iio: adc: ltc2497: select the channel set per device
      iio: adc: ltc2497: add LTC2493 support

Andrew Davis (1):
      nvmem: m24lr: Remove use of i2c_match_id()

Andy Shevchenko (13):
      iio: light: opt4001: Re-use generic struct s32_fract
      math.h: Add mult_fract() that takes struct __Txx_fract as argument
      iio: adc: ad4030: Switch to use mult_fract() helper
      iio: adc: ltc2378: Switch to use mult_fract() helper
      iio: dac: ad5766: Convert GENMASK() to use static parameters
      iio: afe: rescale: Don't use ULL(1) << x instead of BIT_ULL(x)
      iio: light: opt4060: Remove dead code
      iio: common: ssp_sensors: Use __packed instead of __packed__
      iio: core: Split debugfs routines
      iio: core: Use an API instead of relying on a specific error code
      iio: common: ssp_sensors: Use __packed instead of __packed__
      iio: chemical: ccs811: Use __packed shortcut for compiler attribute
      iio: chemical: sgp30: Use __packed shortcut for compiler attribute

AngeloGioacchino Del Regno (1):
      spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler

Antoniu Miclaus (11):
      iio: adc: ade9000: fix ADE9000 full-scale RMS and PCF codes
      dt-bindings: iio: adc: adi,ade9000: add adi,ade9430 compatible
      iio: adc: ade9000: gate the DICOEFF write behind a chip_info flag
      iio: adc: ade9000: add support for ADE9430
      docs: iio: ade9000: document ADE9430 support
      dt-bindings: iio: adc: ad4080: add AD4886 support
      iio: adc: ad4080: add support for AD4886
      iio: adc: ade9000: parameterise the reactive power channel
      dt-bindings: iio: adc: adi,ade9000: add adi,ade9039 compatible
      iio: adc: ade9000: add support for ADE9039
      docs: iio: ade9000: document ADE9039 support

Arina Kharlamova (1):
      iio: gyro: fxas21002c: Get the regulators from the sensor device

Arka Mondal (6):
      iio: light: apds9960: Report the available lists via read_avail()
      iio: light: max44000: Report the available lists via read_avail()
      iio: humidity: hdc100x: Report the available lists via read_avail()
      iio: gyro: mpu3050: Fix the scale list and report it via read_avail()
      iio: light: isl29125: Report the scale list via read_avail()
      iio: light: max44009: Report the integration time via read_avail()

Arnav Kapoor (33):
      iio: dac: ad5686: fix channels member name in kernel-doc
      iio: imu: inv_icm42600: drop stale vdd_supply kernel-doc
      iio: imu: inv_icm42600: fix kernel-doc Return: sections
      iio: imu: inv_mpu6050: fix kernel-doc warnings
      iio: core: fix signed integer overflow in iio_str_to_fixpoint()
      iio: proximity: sx9310: report a hysteresis of 0 when it is disabled
      dt-bindings: iio: adc: xlnx,zynqmp-ams: limit external channels to 30-50
      iio: adc: xilinx-ams: fix out-of-bounds accesses when parsing channels
      iio: proximity: sx9310: reject out-of-range hardware gain values
      iio: proximity: sx9360: reject out-of-range hardware gain values
      iio: proximity: sx9324: reject reserved gain values on read
      iio: proximity: sx9310: fix semtech,proxraw-strength = <0>
      iio: proximity: sx9310: keep the IRQ balanced across suspend and resume
      iio: proximity: sx9324: keep the IRQ balanced across suspend and resume
      iio: proximity: sx9360: keep the IRQ balanced across suspend and resume
      iio: imu: inv_mpu6050: use named initializers for temp in hw_info[]
      iio: light: bh1745: fix 16-bit register accesses
      iio: proximity: sx9360: use an int array for the sampling frequency range
      iio: proximity: aw96103: report negative proximity diff values
      iio: proximity: aw96103: use the default configuration without firmware
      iio: proximity: aw96103: wait for the configuration load before freeing
      iio: proximity: aw96103: reject out-of-range debounce and hysteresis values
      iio: proximity: sx_common: fix raw reads while the trigger is in use
      iio: proximity: sx9324: fix proximity threshold writes
      iio: proximity: sx9324: reject negative hysteresis values
      iio: proximity: sx9360: fix hardware gain encoding
      iio: proximity: sx9360: fix proximity threshold writes
      iio: proximity: sx9360: reject negative hysteresis values
      iio: proximity: sx9310: reject fractional event values
      iio: proximity: sx9324: reject fractional event values
      iio: proximity: sx9360: reject fractional event values
      iio: proximity: sx9310: use an int array for the sampling frequency table
      iio: proximity: sx9324: use an int array for the sampling frequency table

Avi Weiss (1):
      spmi: mtk-pmif: retain controllers for removal

Baoli Zhang (1):
      issei: kobject_del() firmware client dirs

Bartosz Golaszewski (2):
      nvmem: don't use devres in subsystem code
      nvmem: use const APIs for legacy sysfs attributes

Biju Das (1):
      iio: adc: rzg2l_adc: Add fwnode_xlate() callback

Brian Masney (1):
      extcon: max77843: convert to module_platform_driver()

Brian Norris (11):
      iio: light: us5182d: Discard pm_runtime_put_autosuspend() return values
      iio: light: tsl2583: Discard pm_runtime_put_autosuspend() return values
      iio: light: rpr0521: Discard pm_runtime_put_autosuspend() return values
      iio: light: pa12203001: Discard pm_runtime_put_autosuspend() return values
      iio: imu: kmx61: Discard pm_runtime_put_autosuspend() return values
      iio: chemical: atlas-sensor: Discard pm_runtime_put_autosuspend() return values
      iio: adc: ti-ads1015: Discard pm_runtime_put_autosuspend() return values
      iio: adc: rcar-gyroadc: Discard pm_runtime_put_autosuspend() return values
      iio: gyro: fxas21002c: Discard pm_runtime_put_autosuspend() return values
      iio: light: apds9960: Discard pm_runtime_put_autosuspend() return values
      iio: Discard pm_runtime_put_autosuspend() return values

Carlos Casadiego (1):
      iio: temperature: ltc2983: pass leak detector type explicitly

Carlos Llamas (2):
      rust_binder: add state_hashed and transactions_hashed files
      rust_binder: disallow binder fd transfers

Chang Yu (2):
      dt-bindings: iio: light: add as7343
      iio: light: add AS7343 multi-spectral sensor driver

Changhuang Liang (4):
      dt-bindings: peci: Add StarFive JHB100 PECI controller
      peci: controller: Add StarFive JHB100 PECI driver
      peci: Add support for PECI CC 0x83 retry condition
      peci: cpu: Add Intel Granite Rapids support

Changyul Lee (1):
      iio: trigger: free hrtimer and loop triggers on configfs release

Chao Xu (1):
      coresight: funnel: inport schedule by priority can not take work

Chen Ni (1):
      iio: adc: ad4134: Fix duplicate data_read mux state request

Chen-Yu Tsai (2):
      power: sequencing: Allow desc=NULL in enable/disable stub functions
      iio: adc: rzt2h: depend on POWER_SEQUENCING instead of selecting it

Chris Chen (1):
      spmi: mtk-pmif: Set up the SWINF channel before adding the buses

Chris Down (2):
      comedi: Prevent writes to the buffer through read-only mappings
      comedi: Reject MAP_PRIVATE mappings of the buffer

Christoph Rudorff (2):
      dt-bindings: iio: light: gp2ap002: add leda power supply
      iio: light: gp2ap002: add led power supply

Daniel Balint (2):
      iio: adc: add cros_ec_pwrmon driver
      mfd: cros_ec: Load cros_ec_pwrmon on supported ECs

Danish Khateeb (1):
      counter: Allow 32-bit tasks to use the character device

David Lechner (TI) (5):
      iio: adc: ti-ads112c14: fix negative settlingtime check
      iio: adc: ti-ads112c14: fix settlingtime creep on write back
      docs: iio: add documentation for ti-ads112c14 driver
      iio: adc: ti-ads112c14: parameterize GPIO register field macros
      iio: adc: ti-ads112c14: add gpio support

Demeter Barna (2):
      dt-bindings: nvmem: qfprom: Add SM8350 compatible
      nvmem: qfprom: Add the SM8350 keepout regions

Di Wu (1):
      iio: cros_ec: use sysfs_emit() in show callbacks

Diego Fernando Mancera Gomez (1):
      uio: fsl_elbc_gpcm: preserve platform_get_irq() errors

Dileep Kumar Nagavarapu (12):
      iio: adc: xilinx-xadc: Correct write edge in CFG
      iio: adc: xilinx-xadc: Refine Zynq read/write error handling on timeout/interrupt
      iio: adc: xilinx-xadc: Fix coding style issues
      iio: adc: xilinx-xadc: Use kernel integer types
      iio: adc: xilinx-xadc: Drop unnecessary masking and dead code
      iio: adc: xilinx-xadc: Use bitfield helpers and bit macros
      iio: adc: xilinx-xadc: Use guard()/scoped_guard() for spinlock locking
      iio: adc: xilinx-xadc: Use guard() for mutex locking
      iio: adc: xilinx-xadc: Simplify common coding patterns
      iio: adc: xilinx-xadc: Add unit suffixes to macro names
      iio: adc: xilinx-xadc: Include appropriate header files
      iio: adc: xilinx-xadc: Add clarifying comments

Ekansh Gupta (1):
      dt-bindings: misc: qcom,fastrpc: Allow hex digits in compute-cb node names

Eric Westphal (1):
      iio: pressure: bmp280: fix bmp580 buffer channel order

Esben Haabendal (9):
      dt-bindings: iio: accel: mma8452: Add drive-open-drain
      iio: accel: mma8452: Fix use-after-free bug in error error path
      iio: accel: mma8452: Fix runtime PM bugs in mma8452_read()
      iio: accel: mma8452: Optimize struct mma8452_data member orders
      iio: accel: mma8452: Only apply trigger type when not set by firmware
      iio: accel: mma8452: Fix unintended comment indent
      iio: accel: mma8452: Add comment block for struct mma8452_data
      iio: accel: mma8452: Allow open drain interrupt pin configuration
      iio: accel: mma8452: Use proper error code when missing device model

Fabio Estevam (2):
      dt-bindings: mfd: mxs-lradc: Fix interrupt order
      iio: adc: mxs-lradc: Fix trigger use-after-free on removal

Fabrice Gasnier (10):
      dt-bindings: iio: adc: stm32-adc: add support for stm32mp23 and stm32mp25
      iio: adc: stm32-adc: core: manage clock prescaler diversity
      iio: adc: stm32-adc: core: configurable number of interrupts
      iio: adc: stm32-adc: rework internal channels data
      iio: adc: stm32-adc: add vreg enable option to manage diversity
      iio: adc: stm32-adc: preferred style cleanup
      iio: adc: stm32-adc: add support for stm32mp25
      iio: adc: stm32-adc: add support for stm32mp23
      iio: adc: stm32-adc: add support for vddgpu on stm32mp23 and stm32mp25
      dt-bindings: nvmem: st,stm32-romem: align patternProperties regex on nvmem-deprecated-cells.yaml

Fan Wu (1):
      iio: light: gp2ap020a00f: use iio_trigger_poll_nested()

Frank Li (2):
      iio: use dmaengine_desc_set_callback()
      slimbus: use dmaengine_desc_set_callback()

Georgi Djakov (4):
      Merge branch 'icc-halliday' into icc-next
      Merge branch 'icc-sm7250' into icc-next
      Merge branch 'qcom-kconfig-unify' into icc-next
      Merge branch 'icc-misc' into icc-next

Gerard Marull-Paretas (5):
      dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
      iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET wait
      iio: magnetometer: mmc5633: Enable the VDD supply
      iio: magnetometer: mmc5633: Add mount matrix support
      dt-bindings: iio: adc: st,stm32-adc: add temperature sensor calibration cells

Greg Kroah-Hartman (36):
      Merge commit 141b164bbe18 ("Merge tag 'char-misc-7.4-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc") into char-misc-next
      Merge tag 'counter-updates-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/wbg/counter into char-misc-next
      MAINTAINERS: add myself as the zlib maintainer
      lib/zlib: update deflate to zlib 1.1.4 release
      lib/zlib: update deflate to zlib 1.2.0 release
      lib/zlib: update deflate to zlib 1.2.0.1 release
      lib/zlib: update deflate to zlib 1.2.0.2 release
      lib/zlib: update deflate to zlib 1.2.0.3 release
      lib/zlib: update deflate to zlib 1.2.0.4 release
      lib/zlib: update deflate to zlib 1.2.0.5 release
      lib/zlib: update deflate to zlib 1.2.0.6 release
      lib/zlib: update deflate to zlib 1.2.0.7 release
      lib/zlib: update deflate to zlib 1.2.0.8 release
      lib/zlib: update deflate to zlib 1.2.1 release
      lib/zlib: update deflate to zlib 1.2.1.1 release
      lib/zlib: update deflate to zlib 1.2.1.2 release
      lib/zlib: update deflate to zlib 1.2.2 release
      lib/zlib: update deflate to zlib 1.2.2.1 release
      lib/zlib: catch code up to the real zlib 1.1.3
      lib/zlib: update deflate to zlib 1.2.2.2 release
      lib/zlib: update deflate to zlib 1.2.2.3 release
      lib/zlib: update deflate to zlib 1.2.2.4 release
      lib/zlib: update deflate to zlib 1.2.3 release
      Merge tag 'peci-next-7.5-rc1' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/iwi/linux into char-misc-next
      Merge tag 'counter-fixes-for-7.4' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/wbg/counter into char-misc-next
      Merge tag 'fpga-for-7.5-rc1' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/fpga/linux-fpga into char-misc-next
      Merge tag 'extcon-next-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/chanwoo/extcon into char-misc-next
      Merge tag 'iio-fixes-for-7.4b' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/jic23/iio into char-misc-next
      Merge tag 'iio-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/jic23/iio into char-misc-next
      Merge tag 'coresight-next-v7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/coresight/linux into char-misc-next
      Merge tag 'mhi-for-v7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/mani/mhi into char-misc-next
      Merge commit c283b6cbdd9c ("Merge tag 'char-misc-7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc") into char-misc-next
      Merge tag 'icc-7.5-rc1' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/djakov/icc into char-misc-next
      Merge tag 'socfpga_firmware_updates_for_v7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux into char-misc-next
      Merge tag 'w1-drv-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/krzk/linux-w1 into char-misc-next
      Merge tag 'spmi-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/spmi/linux into char-misc-next

Guangshuo Li (3):
      iio: adc: ti_am335x_adc: Fix potential use-after-free on DMA unbind
      siox: siox_master_register(): fix master memory leak on registration failure
      siox: siox_master_unregister(): fix potential polling thread leak on master unregister

Haipeng Lin (2):
      bus: mhi: host: pci_generic: Add override config for generic SDX65
      spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler

Hang Suan Wang (3):
      firmware: stratix10-svc: increase args array
      firmware: stratix10-svc: add FCS crypto-service commands for Agilex 5
      firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with SDOS feature

Haotian Zhang (1):
      siox: siox_master_release(): fix memory leak of master buffer on device release

He Xin (2):
      iio: accel: stk8ba50: support mount matrix
      iio: accel: stk8ba50: use a local device pointer

Hemanth Selam (2):
      char: fix typo "threds" in comment
      char: lp: fix typo "compatibilty" in comment

Himanshu Bhardwaj (1):
      tools: iio: Prefer channel-specific scale and offset values

Hungyu Lin (1):
      iio: light: vcnl4035: Fix swapped raw channel readings

Ian Abbott (3):
      comedi: fix another race between polling and detaching
      comedi: amplc_pci230: Correct driver comment for AI EXT_TRIG support
      comedi: Fix race condition when updating struct comedi_file

Ian Rogers (1):
      bus: mhi: host: Fix uninitialized status handling on BHI/BHIe read errors

Ilia Snezhkov (2):
      iio: inkern: guard fwnode_xlate with info_exist_lock
      iio: adc: mt6359: fix MT6357 ISENSE/VCDT and MT6358 VCDT request bits

Ilyas N (1):
      comedi: ni_routing: fix SyntaxWarning in convert_csv_to_c.py

Imre Kaloz (3):
      w1: add a scheduling point to the slave search
      w1: Let bus masters set the search count
      w1: sgi_w1: Search the bus only once

Ishu Brar (2):
      dt-bindings: interconnect: qcom: Add SM7250 RPMh NoC
      interconnect: qcom: Add SM7250 interconnect provider driver

Ivy Lopez (1):
      w1: fix spelling mistakes in comments across the subsystem

Jakkapong Saksrisuwan (2):
      iio: accel: kxcjk-1013: Add support for KX022-1020
      iio: adc: mcp320x: Fix scale of the MCP3301

James Clark (10):
      coresight: etm3x: Remove redundant NULL check on perf event attr
      coresight: etm-perf: Serialize AUX topology access
      coresight: etm4x: Remove perf symlink if config registration fails
      coresight: etm4x: Fix truncation of nr_ext_inp
      coresight: etm-perf: Fix sink device reference leak in etm_setup_aux()
      coresight: syscfg: Take csdev lock when removing owned features
      coresight: syscfg: Fix deadlock in cscfg_create_device() error path
      coresight: Fix resource leaks on coresight_build_path() errors
      coresight: etm3x: Don't ignore etm_parse_event_config() errors
      coresight: etm3x: Prohibit modifying seq_curr_state while session is enabled

Jan Remes (3):
      iio: light: tsl2591: add I2C device ID table
      iio: light: tsl2591: report saturation
      iio: light: tsl2591: improve lux calculation precision

Janani Sunil (1):
      iio: dac: ad5529r: Clean up definitions and regmap configuration

Jean-Baptiste Maneyrol (1):
      iio: imu: inv_icm42600: update gyro start and stop delay

Jeehoon Kim (1):
      comedi: adv_pci1710: prevent NULL deref in command test

Jenhao Chen (1):
      rust_binder: use Atomic::add() in BinderStats

Jesper X Nilsson (3):
      dt-bindings: iio: light: opt4001: add opt4041
      iio: light: opt4001: refactor driver to prepare to support more devices
      iio: light: opt4001: add support for opt4041

Jiale Yao (2):
      bus: mhi: ep: cancel reset work during controller teardown
      misc: bh1770glc: queue proximity work on freezable workqueue

Jie Gan (4):
      coresight: tpda: fix race between refcnt check and register access
      coresight: Fix clock refcount imbalance on platform remove
      coresight: tnoc: Fix clock refcount imbalance on platform remove
      coresight: tnoc: fix trace ID path assignment failure on non-AMBA tnoc

Jinseob Kim (8):
      dt-bindings: iio: add Open Sensor Fusion device
      Documentation: iio: add Open Sensor Fusion driver overview
      iio: osf: add protocol decoding
      iio: osf: add validated stream parser
      iio: osf: add UART transport and core receive path
      iio: osf: add IIO devices from capability reports
      iio: osf: keep the RAW cache current when the buffer is full
      iio: osf: avoid a large stack frame in osf_core_init

Jishnu Prakash (1):
      spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()

Joe LeVeque (2):
      iio: imu: inv_icm42600: return -EBUSY for temperature reads when idle
      iio: imu: inv_icm42600: remove temperature sensor enable/disable

John Erasmus Mari Geronimo (2):
      dt-bindings: iio: temperature: add ADI MAX30210
      iio: temperature: add support for Analog Devices MAX30210

Jonathan Cameron (95):
      iio: light: pa12203001: Use guard() to simplify lock handling.
      iio: gyro: fxas21002c: Use guard(mutex)() for remaining simple cases.
      iio: adc: ti-adc161s626: use iio_push_to_buffers_with_ts()
      iio: adc: mt6360-adc: use iio_push_to_buffers_with_ts()
      iio: adc: ad4130: use iio_push_to_buffers_with_ts()
      iio: addac: ad74413r: use iio_push_to_buffers_with_ts()
      iio: gyro: mpu3050: use iio_push_to_buffers_with_ts()
      iio: imu: bno055: use iio_push_to_buffers_with_ts()
      iio: light: as73211: use iio_push_to_buffers_with_ts()
      iio: light: vcnl4035: use iio_push_to_buffers_with_ts()
      iio: pressure: mprls0025pa: use iio_push_to_buffers_with_ts()
      iio: pressure: ms5611: use iio_push_to_buffers_with_ts()
      iio: proximity: isl29501: use iio_push_to_buffers_with_ts()
      iio: proximity: sx9500: use iio_push_to_buffers_with_ts()
      iio: imu: smi330: use iio_push_to_buffers_with_ts()
      iio: imu: bmi270: use iio_push_to_buffers_with_ts()
      iio: imu: inv_icm42600: use iio_push_to_buffers_with_ts()
      iio: health: afe4403: use iio_push_to_buffers_with_ts()
      iio: health: afe4404: use iio_push_to_buffers_with_ts()
      iio: adc: ad799x: use iio_push_to_buffers_with_ts()
      iio: common: scmi_sensors: use iio_push_to_buffers_with_ts()
      iio: adc: ad7766: use iio_push_to_buffers_with_ts()
      iio: imu: smi240: use iio_push_to_buffers_with_ts()
      iio: adc: cc10001_adc: use iio_push_to_buffers_with_ts()
      iio: adc: hx711: use iio_push_to_buffers_with_ts()
      iio: potentiostat: lmp91000: use iio_push_to_buffers_with_ts() with a scan struct on stack
      iio: humidity: am2315: use iio_push_to_buffers_with_ts() with a scan struct on stack
      iio: humidity: hdc100x: use iio_push_to_buffers_with_ts() with a scan struct on stack
      iio: imu: bmi323: use iio_push_to_buffers_with_ts()
      iio: gyro: fxas21002c: restrict available_scan_masks to all angular velocity channels
      iio: gyro: fxas21002c: use iio_push_to_buffers_with_ts() with explicit structure
      iio: adc: ad7887: ensure tx_cmd_buf is DMA safe
      iio: adc: ad7887: use iio_push_to_buffers_with_ts()
      iio: humidity: hts221: align scan buffer for DMA safety
      iio: humidity: hts221: use iio_push_to_buffers_with_ts()
      iio: common: cros_ec_sensors: use iio_push_to_buffers_with_ts()
      iio: common: ssp_sensors: use iio_push_to_buffers_with_ts()
      iio: imu: st_lsm6dsx: use iio_push_to_buffers_with_ts()
      iio: imu: bmi160: use iio_push_to_buffers_with_ts()
      iio: accel: mma8452: unregister own trigger rather than current one
      iio: accel: mma8452: poll own trigger from interrupt handler
      iio: adc: max1027: poll own trigger from interrupt handler
      iio: adc: ti-ads1119: poll own trigger from interrupt handler
      iio: adc: mxs-lradc-adc: poll own trigger from interrupt handler
      iio: adc: at91-sama5d2: poll own trigger on data ready interrupt
      iio: light: vl6180: poll own trigger from interrupt handler
      iio: proximity: vl53l0x-i2c: poll own trigger from interrupt handler
      iio: adc: ad4691: poll own trigger from interrupt handler
      iio: chemical: scd30: poll own trigger from interrupt handler
      iio: proximity: vl53l1x-i2c: poll own trigger from interrupt handler
      iio: proximity: irsd200: poll own trigger from interrupt handler
      iio: light: vcnl4000: poll own trigger from interrupt handler
      iio: adc: at91_adc: poll the enabled trigger from interrupt handler
      iio: light: st_uvis25: notify the current trigger when done
      iio: light: opt4060: fix inverted own trigger check
      iio: core: add default_trigger and take reference in iio_device_register()
      media: pci: mgb4: use IIO default_trigger
      iio: chemical: ens160: use default_trigger
      iio: adc: ad4130: use default_trigger
      iio: adc: ad4170-4: use default_trigger
      iio: adc: ad7768-1: use default_trigger
      iio: adc: ad7779: use default_trigger
      iio: adc: ti-ads131e08: use default_trigger
      iio: addac: ad74115: use default_trigger
      iio: addac: ad74413r: use default_trigger
      iio: temperature: tmp006: use default_trigger
      iio: adc: ad4062: use default_trigger
      iio: accel: bma220: use default_trigger
      iio: accel: bma400: use default_trigger
      iio: imu: smi330: use default_trigger
      iio: light: acpi-als: use default_trigger
      iio: chemical: scd30: use default_trigger
      iio: accel: bma180: use default_trigger
      iio: accel: kxcjk-1013: use default_trigger
      iio: accel: mma8452: use default_trigger
      iio: chemical: ccs811: use default_trigger
      iio: pressure: mpl3115: use default_trigger
      iio: common: st_sensors: use default_trigger
      iio: common: hid-sensors: use default_trigger
      iio: pressure: bmp280: use default_trigger
      iio: light: vl6180: use default_trigger
      iio: gyro: itg3200: use default_trigger
      iio: imu: bmi160: use default_trigger
      iio: accel: adxl355: use default_trigger
      iio: gyro: adxrs290: use default_trigger
      iio: accel: adxl372: use default_trigger
      iio: light: si1145: use default_trigger
      iio: adc: ti-tsc2046: use default_trigger
      iio: accel: mxc4005: use default_trigger
      iio: gyro: mpu3050: use default_trigger
      iio: adc: max1027: complete the EOC wait when using an external trigger
      Merge tag 'v7.4-rc4' into togreg
      iio: hid-sensors: use iio_push_to_buffers_with_ts()
      iio: magnetometer: als31300: print the regmap error code on read failure
      Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' into togreg

Jorijn van der Graaf (3):
      dt-bindings: vendor-prefixes: Add Goermicro
      dt-bindings: iio: pressure: infineon,dps310: Add Goermicro SPL07-003
      iio: pressure: dps310: add Goermicro SPL07-003 support

Josef Bacik (2):
      iio: buffer: let the block keep its DMA fence
      iio: imu: inv_mpu6050: don't disable the IRQ under lock

Joseph Telaak (6):
      iio: ABI: Move out_resistance_raw_available to sysfs-bus-iio
      iio: potentiometer: mcp4018: Report the available wiper positions
      dt-bindings: iio: potentiometer: Add Analog Devices AD5246
      iio: potentiometer: mcp4018: Turn on the vdd supply
      iio: potentiometer: mcp4018: Move the scale divisor into the per-part config
      iio: potentiometer: mcp4018: Add Analog Devices AD5246

Joshua Crofts (21):
      staging: iio: adc: ad7816: remove obsolete driver
      iio: update email for Joshua Crofts
      iio: accel: bmc150: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: accel: kxcjk-1013: remove redundant pm_runtime_dont_use_autosuspend() calls
      iio: accel: mma9551: remove redundant pm_runtime_dont_use_autosuspend() calls
      iio: accel: mma9553: remove redundant pm_runtime_dont_use_autosuspend() calls
      iio: adc: at91-sama5d2_adc: remove reduntant pm_runtime_dont_use_autosuspend() calls
      iio: adc: imx93_adc: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: gyro: bmg160: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: imu: kmx61: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: light: vncl4035: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: magnetometer: bmc150_magn: remove redundant pm_runtime_dont_use_autosuspend() call
      iio: gyro: adis16080: reorder headers
      iio: gyro: adis16130: apply iwyu principle
      iio: gyro: adis16260: apply iwyu principle
      iio: gyro: adxrs290: apply iwyu principle
      iio: gyro: adxrs450: sort headers
      iio: gyro: adxrs450: apply iwyu principle
      iio: gyro: st_gyro: apply iwyu principle
      iio: gyro: adis16080: apply iwyu principle
      iio: gyro: adis16136: apply iwyu principle

Juerg Haefliger (1):
      bus: mhi: host: pci_generic: Add HP Snapdragon X72 5G modem support

Jun Yan (1):
      dt-bindings: extcon: tusb320: add SGM7220 fallback compatible

Kanak Shilledar (7):
      dt-bindings: iio: imu: icm42600: Drop interrupt requirement
      dt-bindings: iio: imu: icm42600: Add ICM-42370-P
      iio: imu: inv_icm42607: Simplify IIO channel macros
      iio: imu: inv_icm42607: Initialize gyro based on chip_info
      iio: imu: inv_icm42607: Add support for ICM-42370-P
      iio: imu: inv_icm42607: Implement MREGx register access
      iio: imu: inv_icm42607: Add accelerometer calibbias support

Konrad Dybcio (1):
      interconnect: qcom: icc-rpm: skip duplicate SMD RPM node votes

Krishna Chaitanya Chundru (1):
      bus: mhi: host: pci_generic: Avoid graceful power down when device is disconnected

Kryštof Černý (1):
      iio: adc: mcp3422: Add the compatibles from the binding

Krzysztof Kozlowski (2):
      interconnect: qcom: Consistently enable MSM8916, MSM8939 and SDX65
      interconnect: qcom: Consistently handle MSM8953, MSM8976 and others

Kurt Borja (11):
      dt-bindings: adc: add excitation-current-chopping property
      dt-bindings: iio: adc: support the TI ADS126x ADC family
      iio: adc: add the ti-ads1262 driver
      iio: adc: ti-ads1262: support per-channel sampling frequency
      iio: adc: ti-ads1262: support per-channel reference and gain
      iio: adc: ti-ads1262: support input chopping
      iio: adc: ti-ads1262: support excitation currents
      iio: adc: ti-ads1262: support triggered buffer sampling
      iio: adc: ti-ads1262: support REFOUT and VBIAS regulators
      iio: adc: ti-ads1262: support common mode supplies
      iio: adc: ti-ads1262: use umin() for excitation array lengths

Kyle Hsieh (1):
      dt-bindings: iio: adc: lltc,ltc2497: Make vref-supply optional for LTC2305/LTC2309

Lad Prabhakar (8):
      dt-bindings: iio: adc: renesas,r9a09g077-adc: Add RZ/V2H(P) and RZ/V2N support
      iio: adc: rzt2h: Wait for the analog part to stop after a forced stop
      iio: adc: rzt2h: Add chip-specific configuration
      iio: adc: rzt2h: Add optional reset support
      iio: adc: rzt2h: Prepare for SoCs without sample state registers
      iio: adc: rzt2h: Prepare for SoCs with different ADC info
      iio: adc: rzt2h: Use scan type for ADC scale
      iio: adc: rzt2h: Add support for RZ/V2H(P) SoC

Lee Jones (16):
      iio: adc: stm32-adc: Validate channel index before writing chan_name
      iio: adc: stm32-adc: Detach chained IRQ handler before removing domain
      iio: imu: adis: Clear pointers after freeing in adis_update_scan_mode()
      iio: light: tsl2591: Prevent infinite recursion on threshold boundaries
      iio: accel: adxl313: Prevent FIFO buffer overflow in adxl313_fifo_transfer()
      iio: accel: adxl313: Reject sub-base ODR codes in adxl313_read_raw()
      iio: adc: pac1934: Fix custom attribute allocation and channel bounds
      iio: proximity: isl29501: Fix division by zero and overflow in isl29501_set_freq()
      iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary device wrapper in release callback
      iio: adc: qcom-spmi-adc5-gen3: Reject empty reg property in probe
      w1: Free slave structure in w1_slave_release()
      w1: Synchronise thread teardown with netlink callbacks
      w1: Return actual bytes read from w1_read_block() and rw_read()
      w1: Protect w1_masters traversal with w1_mlock during removal
      w1: ds28e04: Always allocate family data to avoid NULL dereference
      w1: sgi: Add timeout to sgi_w1_wait() polling loop

Lee Youngjoon (1):
      interconnect: qcom: Propagate BCM vote commit errors

Leo Yan (1):
      coresight: perf: End AUX output when an event is throttled

Li Youhong (1):
      counter: rz-mtu3-cnt: put runtime PM ref if counter init fails

Lin Tzu Yang (1):
      iio: dummy: free the sw device on configfs release

Linus Walleij (6):
      dt-bindings: iio: light: sharp,gp2ap020a00f: Add VCC supply
      dt-bindings: iio: light: sharp,gp2ap020a00f: Add GP2AP030A00F
      iio: light: gp2ap020a00f: Enable the VCC supply
      iio: light: gp2ap020a00f: Prepare for chip variants
      iio: light: gp2ap020a00f: Add GP2AP030A00F support
      misc: sram: Enable runtime PM

Liu Yufei (3):
      dt-bindings: iio: proximity: Add Vishay VCNL36829
      iio: proximity: Add driver for Vishay VCNL36829
      iio: imu: bmi270: fix zero timestamp in triggered buffer

Luca Weiss (1):
      iio: adc: qcom-spmi-adc5: Add battery thermal channels

Maciej Andrzejewski ICEYE (1):
      uio: uio_pdrv_genirq: restore UIO name without the unit address

Manivannan Sadhasivam (2):
      bus: mhi: host: Add mhi_pm_suspend_force() API
      bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend

Maoyi Xie (10):
      iio: magnetometer: rm3100: check TMRC in rm3100_get_samp_freq()
      iio: addac: ad74115: check the rate code in ad74115_get_adc_rate()
      iio: imu: bno055: check the hw_xlate lookup in bno055_get_regmask()
      iio: imu: bmi323: check the config fields used as table indices
      iio: imu: bno055: restore the order of the gyroscope range codes
      iio: accel: adxl380: check the HPF corner code in adxl380_get_hpf()
      iio: accel: fxls8962af: return int from two read helpers
      iio: accel: fxls8962af: check WAKE_ODR in fxls8962af_read_samp_freq()
      iio: light: rpr0521: check the gain index in rpr0521_get_gain()
      iio: accel: adxl345: prevent FIFO buffer overflow in adxl345_fifo_transfer()

Marcelo Schmitt (16):
      iio: adc: ad4134: Adjust register map range
      iio: adc: ad4134: Sign extend sample data
      iio: adc: ad4134: Apply reset recovery wait time
      iio: adc: ad4134: Update include list to comply with IWYU principles
      iio: adc: ad4134: Serialize single-read operations
      iio: adc: ad4134: Protect conventional device access from debug accesses
      iio: adc: ad4134: Run shorter transfers when CRC is disabled
      iio: ABI: Add sinc6 filter_type
      iio: adc: ad4134: Add support for digital filter type selection
      iio: adc: ad4134: Support buffered data read
      dt-bindings: iio: adc: adi,ad4134: Document SPI connection mode
      dt-bindings: iio: adc: adi,ad4134: Document external multiplexer usage
      iio: adc: ad4134: Support SPI 4-wire mode
      dt-bindings: iio: adc: adi,ad4134: Document PWM usage
      iio: adc: ad4134: Support high-speed data capture
      Docs: iio: Add AD4134

Marco Chen (4):
      iio: health: max30102: rename fifo_count() to fifo_ready()
      iio: health: max30102: propagate I2C read errors
      tools: iio: iio_generic_buffer: return 0 on success
      tools: iio: iio_generic_buffer: return error if no channels can be enabled

Marek Vasut (2):
      extcon: ptn5150: Make CON_DET configurable
      dt-bindings: extcon: ptn5150: Document CON_DET enable

Maria Sheikh (1):
      staging: iio: addac: adt7316: return 0 in _adt7316_store_enabled

Marius Cristea (1):
      unaligned: introduce be56 unaligned accessors

Mark Brown (1):
      iio: max30210 Fix missing header in max30210

Markus Elfring (1):
      iio: adc: sun20i-gpadc: Use devm_reset_control_get_exclusive_deasserted() in sun20i_gpadc_probe()

Matti Vaittinen (4):
      dt-bindings: iio: Support ROHM BD79111
      iio: adc: rohm-bd79112: Add chip info structure
      iio: adc: rohm-bd79112: Support ROHM BD79111
      iio: dac: rohm-bd79703: Fix full-scale voltages

Maxime Chevallier (2):
      dt-bindings: iio: adc: add Texas Instruments TLA2528
      iio: adc: add driver for Texas Instruments TLA2528 adc

Michael Schanne (1):
      Revert "uio: use threaded interrupts"

Miles Krause (1):
      extcon: ptn5150: fix fwnode reference leak in ptn5150_i2c_probe()

Mohammed Rayan (1):
      iio: magnetometer: rm3100: correct TMRC 0x9e sampling frequency

Muhammad Abu Bakar (2):
      dt-bindings: iio: pressure: add Sensirion SDP31
      iio: pressure: add Sensirion SDP31 driver

Muhammad Huda Nugroho (1):
      bus: mhi: host: pci_generic: Enlarge the generic Qualcomm IP_HW0 rings to 512

Muzaffer Kadir (1):
      dt-bindings: nvmem: Add compatible for MSM8952

Myeonghun Pak (1):
      bus: mhi: host: pci_generic: Shut down the health check timer on removal

Nazim Amirul (1):
      fpga: altera-cvp: Add Agilex5 CVP credit register support

Neil Armstrong (4):
      dt-bindings: iio: add: document the MAX34417 Four-Channel High Dynamic Range Power Accumulator
      units: Add MICROOHM_PER_MILLIOHM
      iio: adc: add driver for the MAX34417 Four-Channel High Dynamic Range Power Accumulator
      docs: iio: add documentation for MAX34417 driver

Nguyen Minh Tien (1):
      dt-bindings: nvmem: SID: Add binding for A733 SID controller

Nikhil Gautam (1):
      iio: chemical: ags02ma: Check for short I2C reads

Niloy Meharchandani (2):
      staging: iio: frequency: ad9834: use devm_mutex_init()
      iio: accel: msa311: use devm_mutex_init()

Nithishvelan M (3):
      staging: iio: impedance-analyzer: ad5933: use guard(mutex) in ad5933_show()
      staging: iio: frequency: ad9832: use devm_mutex_init()
      staging: iio: impedance-analyzer: ad5933: use devm_mutex_init()

Nuno Sá (6):
      iio: dac: adi-axi-dac: fix swapped arguments in axi_dac_set_sample_rate()
      iio: buffer: fix bounce buffer use-after-free on unregister
      iio: adc: ad7887: fix on-chip reference enable logic
      iio: adc: ad7887: drop platform data support
      iio: adc: ad7266: drop platform data support
      iio: adc: ad7791: drop platform data support

Olivier Louvignes (2):
      dt-bindings: iio: adc: Add the Ingenic X1600 ADC
      iio: adc: Add a driver for the Ingenic X1600 ADC

Olivier Moysan (1):
      iio: adc: stm32-adc: manage characterization voltage diversity

Oscar Alejandro Sánchez Lucero (5):
      iio: consumers: fix kernel-doc parameter name in fwnode_iio_channel_get_by_name()
      iio: gts-helper: fix duplicate NOTE section in struct iio_itime_sel_mul
      iio: pressure: abp060mg: Fix max pressure value for abp001pg
      iio: pressure: abp060mg: Check for short I2C transfers
      iio: light: apds9160: Remove duplicate assignment of chip->client

Paul Menzel (1):
      mei: vsc: Probe synchronously to not stall all module loading

Paulius Zaleckas (5):
      dt-bindings: vendor-prefixes: Add ZillTek Technology
      dt-bindings: iio: pressure: infineon,dps310: Add Zilltek ZTS8032
      iio: pressure: dps310: add per-chip data
      iio: pressure: dps310: add an OF match table
      iio: pressure: dps310: add Zilltek ZTS8032 support

Pawel Zalewski (12):
      iio: accel: use named initializers for acpi_device_id
      iio: adc: use named initializers for acpi_device_id
      iio: dac: use named initializers for acpi_device_id
      iio: gyro: bmg160_i2c: use named initializers for acpi_device_id
      iio: humidity: use named initializers for acpi_device_id
      iio: imu: use named initializers for acpi_device_id
      iio: light: use named initializers for acpi_device_id
      iio: magnetometer: use named initializers for acpi_device_id
      iio: potentiometer: max5487: use named initializers for acpi_device_id
      iio: pressure: use named initializers for acpi_device_id
      iio: proximity: use named initializers for acpi_device_id
      iio: temperature: max30208: use named initializers for acpi_device_id

Peder Bergan (2):
      rust_binder: Reuse the thread lock in get_work_local()
      rust_binder: Reuse the free-index node in the range allocator

Peng Fan (1):
      counter: ti-ecap-capture: use regmap_assign_bits() for conditional set/clear

Pengpeng Hou (4):
      iio: light: vl6180: select triggered buffer support
      iio: proximity: vl53l0x: select triggered buffer support
      iio: adc: ti-ads112c14: select triggered buffer support
      interconnect: qcom: select REGMAP_MMIO for RPM and RPMh

Phil Williams (1):
      iio: imu: st_lsm6dsx: set ts_sensitivity on parts without freq_fine

Pop Ioan Daniel (2):
      dt-bindings: iio: adc: ad7405: Add ADuM7801/7802/7811/7812 support
      iio: adc: ad7405: Add support for ADuM7801/7802/7811/7812

Pramod Maurya (1):
      dt-bindings: iio: adc: Convert xilinx-xadc bindings to YAML schema

Qianhui Xu (2):
      coresight: ctcu: add missing MODULE_DEVICE_TABLE()
      coresight: tpda: add missing MODULE_DEVICE_TABLE()

Radu Sabau (8):
      iio: imu: adis: Fix custom reset dispatch in adislib
      iio: imu: adis: Add optional self_test callback
      iio: imu: adis: Add optional init callback
      dt-bindings: iio: imu: Add bindings for ADI ADIS16607
      iio: imu: Add driver for the ADI ADIS16607
      iio: imu: adis16607: Add external clock sync support
      iio: imu: adis16607: Add calibration bias support for gyro/accel
      iio: imu: adis16475: Use the reset timeouts of the ADIS1657x

Raffaele Tranfaglia (8):
      staging: iio: addac: adt7316: use dev_err_probe() for ldac GPIO
      iio: light: al3010: fix out-of-bounds read of the scale table
      iio: light: adux1020: harden sampling frequency table lookup
      iio: test: iio-test-format: check that nothing is written past the string
      iio: test: iio-test-format: add test case for char format
      iio: light: adux1020: extract the FIFO byte count with FIELD_GET()
      iio: light: adux1020: use guard() to simplify lock handling
      iio: light: adux1020: return early on unsupported channel types

Randy Dunlap (1):
      coresight: coresight.h: add '*' to kernel-doc lines

Rickard x Andersson (3):
      iio: adc: ti-ads7924: Wait after hardware reset
      iio: adc: ti-ads7924: Use msleep() for reset pulse
      iio: adc: ti-ads7924: Use reset controller for hardware reset

Rodrigo Alencar (24):
      iio: frequency: ad9910: powerdown fix
      iio: frequency: ad9910: round up FM gain scale
      iio: backend: use the consumer fwnode for named lookups
      iio: backend: add devm_iio_backend_get_optional()
      dt-bindings: iio: frequency: add adi,ad9910-axi-backend
      dt-bindings: iio: frequency: ad9910: add io-backends property
      iio: frequency: ad9910: move channel indexes into a shared header
      iio: frequency: ad9910: add axi backend driver
      iio: frequency: ad9910: support drctl control
      iio: frequency: ad9910: support iio backend
      iio: ABI: add integration_time for output channels
      docs: iio: ad9910: document DRCTL pin control
      lib: kstrtox: support E notation in kstrtoudec64() and kstrtodec64()
      lib: kstrtox: round to nearest, ties to even in kstrto[u]dec64()
      lib: kstrtox: allow a negative scale in kstrto[u]dec64()
      lib: test-kstrtox: add E notation tests for kstrto[u]dec64()
      iio: test: rescale: compare scales against the precision of the output
      iio: core: use kstrtodec64() to parse fixed-point values
      iio: test: add kunit tests for channel info writes
      iio: core: emit channel prefixes into a struct seq_buf
      iio: buffer: add iio_attr_to_buffer() helper
      iio: core: add struct iio_chan_attr and split attribute creation
      iio: event: add struct iio_event_attr
      iio: buffer: add struct iio_buffer_attr

Roman Vivchar (11):
      iio: adc: mt6359-auxadc: correct channel types to IIO_VOLTAGE
      iio: adc: mt6359-auxadc: mask conversion ready bit in mt6358_read_imp
      iio: adc: mt6359-auxadc: fix scale calculation
      iio: light: stk3310: migrate to devm_* API
      dt-bindings: iio: light: stk33xx: add power supply support
      iio: light: stk3310: add vdd regulator support
      dt-bindings: iio: light: stk33xx: add stk3337
      iio: light: stk3310: add stk3337 support
      dt-bindings: iio: light: stk33xx: add stk3331
      iio: light: stk3310: add STK3331-A support
      iio: imu: bmi160: fix SPI initialization and reset sequence

Rosen Penev (1):
      misc: sram: do not allow unbinding the device

Rupesh Majhi (29):
      iio: pressure: dps310: fix overflow in pressure compensation
      iio: pressure: dps310: use devm_mutex_init()
      iio: pressure: dps310: read buffered samples from the hardware FIFO
      iio: pressure: dps310: derive the drain interval from the watermark
      iio: pressure: dps310: implement .hwfifo_flush_to_buffer()
      iio: pressure: dps310: wait for a new sample after a ratio change
      iio: adc: qcom-spmi-adc5-gen3: fix lock annotations on mutex helpers
      iio: core: annotate the conditional mode claims
      iio: core: mark the mode lock helpers __context_unsafe
      iio: accel: kionix-kx022a: annotate the lock helpers
      iio: adc: meson_saradc: annotate the lock helpers
      iio: buffer-dma: annotate the queue lock helpers
      iio: light: opt3001: mark the interrupt handler __context_unsafe
      iio: light: veml6031x00: annotate the event enable helpers
      iio: enable context analysis for all drivers
      iio: pressure: dps310: reject a zero rate or oversampling ratio
      iio: pressure: dps310: reset the chip at probe
      iio: pressure: dps310: keep the user's settings across a timeout reset
      iio: pressure: dps310: put the chip in standby on remove
      iio: pressure: dps310: don't wait for new temperature in trigger handler
      dt-bindings: iio: pressure: infineon,dps310: Add interrupts
      iio: pressure: dps310: add a data-ready trigger
      iio: pressure: dps310: sort register field defines high to low
      iio: pressure: dps310: read the coefficients with get_unaligned_be*()
      iio: pressure: dps310: use min() instead of min_t()
      iio: pressure: dps310: use KILO for the Pa to kPa conversion
      iio: pressure: dps310: use time unit macros for sleeps and timeouts
      iio: pressure: dps310: drop the unused i2c_set_clientdata()
      iio: pressure: dps310: include what the driver uses

Ryan Brue (2):
      dt-bindings: iio: adc: mediatek,mt6359-auxadc: add mt6397 PMIC AUXADC
      iio: adc: mt6397-auxadc: add mt6397 PMIC AUXADC driver

Salah Triki (1):
      iio: temperature: tsys02d: Fix state desynchronization on resolution write error

Samuel Dionne-Riel (1):
      iio: imu: st_lsm6dsx: Add ACPI ID SMOCF05 for LSM6DS3TR-C

Sanjay Chitroda (21):
      iio: hid-sensors: remove unused iio_dev argument
      iio: hid-sensors: introduce device managed API
      HID: hid-sensor-hub: introduce device managed API
      iio: gyro: hid-sensor-gyro-3d: convert probe and teardown to devm-managed resources
      iio: accel: hid-sensor-accel-3d: convert probe and teardown to devm-managed resources
      iio: humidity: hid-sensor-humidity: convert probe and teardown to devm-managed resources
      iio: light: hid-sensor-prox: convert probe and teardown to devm-managed resources
      iio: light: hid-sensor-als: convert probe and teardown to devm-managed resources
      iio: magnetometer: hid-sensor-magn-3d: convert probe and teardown to devm-managed resources
      iio: orientation: hid-sensor-incl-3d: convert probe and teardown to devm-managed resources
      iio: orientation: hid-sensor-rotation: convert probe and teardown to devm-managed resources
      iio: position: hid-sensor-custom-intel-hinge: convert probe and teardown to devm-managed resources
      iio: pressure: hid-sensor-press: convert probe and teardown to devm-managed resources
      iio: temperature: hid-sensor-temperature: convert probe and teardown to devm-managed resources
      iio: Remove redundant probe error messages for HID device drivers
      iio: Remove redundant devm_kmemdup() allocation failure messages
      iio: Use dev_err_probe() in HID IIO device drivers
      iio: add probe error messages to hid humidity and temperature drivers
      iio: Simplify trigger setup error checks
      iio: Simplify callback registration error checks
      iio: magnetometer: hid-sensor-magn-3d: remove redundant probe errors

Satyam Gupta (1):
      iio: cros_ec: Use platform sensor_num to unregister FIFO callback

Shehryar Ahmad (2):
      iio: accel: adis16209: add SPI device ID table
      iio: accel: adis16209: Add OF device ID table

Shengqiang Zeng (1):
      rust_binder: unregister shrinker if binderfs initialization fails

Shunbo Shi (1):
      greybus: verify the received message size covers the message header

Shuo Qin (1):
      misc: microchip: pci1xxxx: use a raw spinlock for GPIO IRQs

Siqi Chen (2):
      iio: gyro: adxrs290: propagate chip ID read errors
      iio: imu: bmi323: check i2c_transfer() return value

Slark Xiao (1):
      bus: mhi: host: pci_generic: Update the default autosuspend_delay_ms as 5000ms

Stanislav Aleksandrov (3):
      dt-bindings: interconnect: OSM L3: Add Halliday EPSS L3 compatible
      dt-bindings: interconnect: document the RPMh Network-On-Chip interconnect in Halliday SoC
      interconnect: qcom: Add Halliday interconnect provider driver

Stepan Ionichev (1):
      counter: ti-eqep: Fix runtime PM leak on probe failure

Steve Meek (1):
      bus: mhi: host: pci_generic: Disable doorbell burst mode for Quectel RM500Q-AE

Svyatoslav Ryhel (5):
      iio: core: Export iio_find_channel_from_si() helper
      iio: light: ltr501: Switch to read_avail() op from manual attribute registration
      iio: light: ltr501: Switch to modern match mechanism
      dt-bindings: iio: light: ltr501: Document LTR659 proximity sensor
      iio: light: ltr501: Add support for the LTR-659PS-01 proximity sensor

Tanmay Kathpalia (1):
      fpga: altera-freeze-bridge: clear all illegal request bits

Thanh Nguyen (1):
      comedi: comedi_parport: reject per-CPU IRQs in parport_attach()

Thomas Fourier (1):
      extcon: rtk-type-c: fix IRQ request and release

Tristan Madani (3):
      iio: light: cm32181: validate ACPI object type in cm32181_acpi_get_cpm()
      iio: imu: inv_mpu6050: validate ACPI object types in asus_acpi_get_sensor_info()
      iio: adc: pac1934: validate ACPI _DSM return type and bounds

Uwe Kleine-König (The Capable Hub) (3):
      extcon: max14577: Use named initializers for the platform_device_id array
      extcon: rt8973: Drop unused driver data
      extcon: Use named initializers for arrays of i2c_device_data

Vaibhav Chahar (2):
      iio: adc: mcp3564: Use guard() to manage mutex
      iio: adc: palmas_gpadc: Use guard(mutex) to manage locks

Varshini Rajendran (8):
      dt-bindings: iio: adc: at91-sama5d2: document sama7d65
      dt-bindings: iio: adc: at91-sama5d2: document nvmem-cells
      nvmem: add DEFINE_FREE for nvmem_cell_put cleanup
      iio: adc: at91-sama5d2_adc: use cleanup.h for NVMEM buffer
      iio: adc: at91-sama5d2_adc: rework temp calibration layout handling
      iio: adc: at91-sama5d2_adc: add condition to validate calibration data
      iio: adc: at91-sama5d2_adc: remove unnecessary casts in of_device_id
      iio: adc: at91-sama5d2_adc: adapt the driver for sama7d65

Victor Chernyakin (4):
      iio: prepare iio_format_value to handle higher-precision IIO_VAL_DECIMAL64_* formats
      iio: add IIO_VAL_DECIMAL64_{ATTO,ZEPTO,YOCTO} formats
      dt-bindings: iio: cdc: add Texas Instruments FDC1004
      iio: cdc: add Texas Instruments FDC1004 driver

Vidhu Sarwal (3):
      dt-bindings: vendor-prefixes: Add Benewake
      dt-bindings: iio: proximity: Add Benewake TF-Luna
      iio: proximity: Add Benewake TF-Luna LiDAR driver

Vinayak Katoch (3):
      misc: fastrpc: iterate CB nodes manually instead of of_platform_populate
      misc: fastrpc: move ADSP duplicate session creation to the driver
      dt-bindings: misc: qcom,fastrpc: deprecate qcom,nsessions

Vineet Thakran (1):
      iio: light: tsl4531: Use device-managed cleanup in probe

Wanhui Fu (3):
      iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
      iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
      iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe

Waqar Hameed (2):
      MAINTAINERS: Add Murata IRS-D200 PIR sensor driver
      MAINTAINERS: Add Nicera D3-323-AA PIR sensor driver

Weidong Wang (2):
      iio: pressure: hp206c: Drop the unofficial ACPI ID
      iio: pressure: hp206c: Use a fixed name for the IIO device

Wenqiang Zhao (2):
      iio: accel: adxl345: update period cache after successful write
      iio: accel: adxl345: separate event state from query errors

William Breathitt Gray (2):
      MAINTAINERS: Mark microchip-tcb-capture driver as orphaned
      MAINTAINERS: Mark ftm-quaddec driver as orphaned

Xiangwu Lai (2):
      fpga: altera-hps2fpga: Fix reset control leak
      iio: accel: mc3230: Leave chip in standby on mount matrix probe failure

Xu Rao (1):
      iio: adc: ltc2471: Fix LTC2473 differential offset

Yaohan Li (1):
      iio: buffer: hold a reference while DMA-BUF is attached

Yige Jiang (1):
      interconnect: imx: Hold a device reference for main NoC QoS

Yu Zhang (1):
      iio: trigger: fix use-after-free in current_trigger_store() on concurrent writers

Yu-Ti Kuo (2):
      iio: adc: ina2xx: Fix 32-bit overflow in delay
      iio: adc: ina2xx: Avoid negative sync poll delay

Yuanfang Zhang (1):
      coresight: handle runtime PM resume failures

Yuho Choi (1):
      misc: vmw_vmci: Leak queue pair endpoint if detach fails on exit

Zhiqi Zhang (1):
      iio: chemical: pms7003: Reject frames with invalid length

Zhu Jun (3):
      tools: iio: Keep the buffer index separate from the acquired fd
      tools/counter: Reject invalid watch fields before narrowing
      firmware: stratix10-svc: Keep the firmware node referenced during init

Zixin Wang (1):
      iio: light: cm32181: add support for the CM32183

abu mohammed saleh (1):
      comedi: give each device's mutex its own lockdep class

laixiangwu (2):
      iio: gyro: mpu3050: Split data ready trigger enable/disable into helpers
      iio: gyro: mpu3050: Fix runtime PM refcount leak in trigger enable path

liu haojie (1):
      iio: buffer: use cached timestamp offset in demux

 .mailmap                                           |    2 +
 Documentation/ABI/testing/sysfs-bus-iio            |   29 +
 .../testing/sysfs-bus-iio-potentiometer-mcp4531    |    8 -
 .../testing/sysfs-devices-platform-stratix10-fcs   |   21 +
 .../sysfs-devices-virtual-misc-nitro_enclaves      |  235 +
 .../devicetree/bindings/extcon/extcon-ptn5150.yaml |    5 +
 .../bindings/extcon/extcon-usbc-tusb320.yaml       |   10 +-
 .../devicetree/bindings/iio/accel/fsl,mma8452.yaml |    6 +
 Documentation/devicetree/bindings/iio/adc/adc.yaml |    8 +
 .../devicetree/bindings/iio/adc/adi,ad4080.yaml    |    2 +
 .../devicetree/bindings/iio/adc/adi,ad4134.yaml    |  110 +-
 .../devicetree/bindings/iio/adc/adi,ad7405.yaml    |   25 +-
 .../devicetree/bindings/iio/adc/adi,ade9000.yaml   |   29 +-
 .../devicetree/bindings/iio/adc/adi,max34417.yaml  |  103 +
 .../bindings/iio/adc/atmel,sama5d2-adc.yaml        |   22 +
 .../bindings/iio/adc/ingenic,x1600-adc.yaml        |   59 +
 .../devicetree/bindings/iio/adc/lltc,ltc2497.yaml  |   28 +-
 .../bindings/iio/adc/mediatek,mt6359-auxadc.yaml   |    1 +
 .../bindings/iio/adc/renesas,r9a09g077-adc.yaml    |   38 +-
 .../devicetree/bindings/iio/adc/rohm,bd79112.yaml  |   29 +-
 .../bindings/iio/adc/samsung,exynos-adc.yaml       |    1 +
 .../devicetree/bindings/iio/adc/st,stm32-adc.yaml  |   81 +
 .../devicetree/bindings/iio/adc/ti,ads1262.yaml    |  381 ++
 .../devicetree/bindings/iio/adc/ti,tla2528.yaml    |   91 +
 .../bindings/iio/adc/x-powers,axp209-adc.yaml      |   18 +
 .../devicetree/bindings/iio/adc/xilinx-xadc.txt    |  141 -
 .../devicetree/bindings/iio/adc/xlnx,xadc.yaml     |  164 +
 .../bindings/iio/adc/xlnx,zynqmp-ams.yaml          |    7 +-
 .../devicetree/bindings/iio/cdc/ti,fdc1004.yaml    |   46 +
 .../bindings/iio/dac/microchip,mcp47a1.yaml        |    2 +-
 .../iio/frequency/adi,ad9910-axi-backend.yaml      |   74 +
 .../bindings/iio/frequency/adi,ad9910.yaml         |   38 +
 .../devicetree/bindings/iio/imu/adi,adis16607.yaml |   94 +
 .../bindings/iio/imu/invensense,icm42600.yaml      |   21 +-
 .../devicetree/bindings/iio/light/ams,as7343.yaml  |   64 +
 .../bindings/iio/light/liteon,ltr501.yaml          |    1 +
 .../bindings/iio/light/sharp,gp2ap002.yaml         |    3 +
 .../bindings/iio/light/sharp,gp2ap020a00f.yaml     |   17 +-
 .../devicetree/bindings/iio/light/stk33xx.yaml     |    7 +
 .../devicetree/bindings/iio/light/ti,opt4001.yaml  |    9 +-
 .../bindings/iio/magnetometer/memsic,mmc5633.yaml  |   61 +
 .../bindings/iio/opensensorfusion,osf.yaml         |   55 +
 .../bindings/iio/potentiometer/adi,ad5246-005.yaml |   54 +
 .../bindings/iio/pressure/aosong,adp810.yaml       |    2 +-
 .../bindings/iio/pressure/infineon,dps310.yaml     |   15 +-
 .../bindings/iio/pressure/sensirion,sdp31.yaml     |   51 +
 .../bindings/iio/proximity/benewake,tf-luna.yaml   |   66 +
 .../bindings/iio/proximity/vishay,vcnl36829.yaml   |   55 +
 .../bindings/iio/temperature/adi,max30210.yaml     |   61 +
 .../bindings/interconnect/qcom,halliday-rpmh.yaml  |  131 +
 .../bindings/interconnect/qcom,osm-l3.yaml         |    1 +
 .../bindings/interconnect/qcom,sm7250-rpmh.yaml    |  176 +
 .../devicetree/bindings/mfd/mxs-lradc.yaml         |    8 +-
 .../devicetree/bindings/misc/qcom,fastrpc.yaml     |    4 +-
 .../bindings/nvmem/allwinner,sun4i-a10-sid.yaml    |    1 +
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |    2 +
 .../devicetree/bindings/nvmem/st,stm32-romem.yaml  |    2 +-
 .../bindings/peci/starfive,jhb100-peci.yaml        |   57 +
 .../devicetree/bindings/rtc/st,m41t93.yaml         |    2 +-
 .../devicetree/bindings/trivial-devices.yaml       |    4 -
 .../devicetree/bindings/vendor-prefixes.yaml       |    8 +
 Documentation/iio/ad4134.rst                       |  127 +
 Documentation/iio/ad9910.rst                       |   90 +-
 Documentation/iio/ade9000.rst                      |   44 +-
 Documentation/iio/ads112c14.rst                    |  355 ++
 Documentation/iio/index.rst                        |    4 +
 Documentation/iio/max34417.rst                     |  131 +
 Documentation/iio/open-sensor-fusion.rst           |   81 +
 Documentation/misc-devices/index.rst               |    1 +
 Documentation/misc-devices/socfpga-fcs.rst         |  231 +
 Documentation/userspace-api/ioctl/ioctl-number.rst |    2 +
 Documentation/virt/ne_overview.rst                 |  256 +-
 MAINTAINERS                                        |  169 +-
 drivers/android/binder/allocation.rs               |   13 +-
 drivers/android/binder/freeze.rs                   |    2 +-
 drivers/android/binder/node.rs                     |   46 +-
 drivers/android/binder/node/wrapper.rs             |   14 +-
 drivers/android/binder/page_range.rs               |   26 +-
 drivers/android/binder/process.rs                  |   18 +-
 drivers/android/binder/range_alloc/tree.rs         |   60 +-
 drivers/android/binder/rust_binder_internal.h      |    2 +
 drivers/android/binder/rust_binder_main.rs         |   66 +-
 drivers/android/binder/rust_binderfs.c             |   33 +-
 drivers/android/binder/stats.rs                    |    4 +-
 drivers/android/binder/thread.rs                   |   22 +-
 drivers/android/binder/transaction.rs              |    2 +-
 drivers/bus/mhi/ep/main.c                          |    1 +
 drivers/bus/mhi/host/boot.c                        |   11 +-
 drivers/bus/mhi/host/internal.h                    |    3 +
 drivers/bus/mhi/host/pci_generic.c                 |  162 +-
 drivers/bus/mhi/host/pm.c                          |   38 +-
 drivers/char/apm-emulation.c                       |    2 +-
 drivers/char/lp.c                                  |    2 +-
 drivers/comedi/comedi_fops.c                       |   68 +-
 drivers/comedi/drivers.c                           |   40 +-
 drivers/comedi/drivers/adv_pci1710.c               |    6 +-
 drivers/comedi/drivers/amplc_pci230.c              |    4 +-
 drivers/comedi/drivers/comedi_parport.c            |    5 +-
 .../drivers/ni_routing/tools/convert_csv_to_c.py   |    2 +-
 drivers/counter/counter-chrdev.c                   |    1 +
 drivers/counter/rz-mtu3-cnt.c                      |    9 +-
 drivers/counter/ti-ecap-capture.c                  |    6 +-
 drivers/counter/ti-eqep.c                          |   28 +-
 drivers/extcon/extcon-fsa9480.c                    |    4 +-
 drivers/extcon/extcon-lc824206xa.c                 |    2 +-
 drivers/extcon/extcon-max14526.c                   |    2 +-
 drivers/extcon/extcon-max14577.c                   |    4 +-
 drivers/extcon/extcon-max77843.c                   |    6 +-
 drivers/extcon/extcon-ptn5150.c                    |   52 +-
 drivers/extcon/extcon-rt8973a.c                    |    2 +-
 drivers/extcon/extcon-rt8973a.h                    |    4 -
 drivers/extcon/extcon-rtk-type-c.c                 |   12 +-
 drivers/extcon/extcon-sm5502.c                     |    6 +-
 drivers/firmware/Kconfig                           |   17 +
 drivers/firmware/Makefile                          |    2 +
 drivers/firmware/socfpga-fcs-core.c                |  856 ++++
 drivers/firmware/socfpga-fcs.c                     |  297 ++
 drivers/firmware/stratix10-svc.c                   |  247 +-
 drivers/fpga/altera-cvp.c                          |   72 +-
 drivers/fpga/altera-freeze-bridge.c                |    2 +-
 drivers/fpga/altera-hps2fpga.c                     |    3 +-
 drivers/greybus/operation.c                        |    4 +-
 drivers/hid/hid-sensor-hub.c                       |   35 +
 drivers/hwtracing/coresight/coresight-catu.c       |    8 +
 drivers/hwtracing/coresight/coresight-core.c       |   39 +-
 drivers/hwtracing/coresight/coresight-cpu-debug.c  |   18 +-
 drivers/hwtracing/coresight/coresight-ctcu-core.c  |    9 +
 drivers/hwtracing/coresight/coresight-cti-sysfs.c  |   10 +-
 drivers/hwtracing/coresight/coresight-etm-perf.c   |   49 +-
 drivers/hwtracing/coresight/coresight-etm3x-core.c |    9 +-
 .../hwtracing/coresight/coresight-etm3x-sysfs.c    |   10 +-
 drivers/hwtracing/coresight/coresight-etm4x-core.c |   14 +-
 .../hwtracing/coresight/coresight-etm4x-sysfs.c    |    5 +-
 drivers/hwtracing/coresight/coresight-etm4x.h      |    2 +-
 drivers/hwtracing/coresight/coresight-funnel.c     |   17 +-
 drivers/hwtracing/coresight/coresight-priv.h       |    1 +
 drivers/hwtracing/coresight/coresight-replicator.c |    8 +
 drivers/hwtracing/coresight/coresight-stm.c        |   15 +-
 drivers/hwtracing/coresight/coresight-syscfg.c     |    8 +-
 drivers/hwtracing/coresight/coresight-sysfs.c      |   15 +-
 drivers/hwtracing/coresight/coresight-tmc-core.c   |    8 +
 drivers/hwtracing/coresight/coresight-tnoc.c       |   18 +-
 drivers/hwtracing/coresight/coresight-tpda.c       |   19 +-
 drivers/hwtracing/coresight/coresight-tpiu.c       |    8 +
 drivers/iio/Kconfig                                |    1 +
 drivers/iio/Makefile                               |    4 +
 drivers/iio/accel/adis16209.c                      |   15 +-
 drivers/iio/accel/adxl313.h                        |    2 +-
 drivers/iio/accel/adxl313_core.c                   |   13 +-
 drivers/iio/accel/adxl345_core.c                   |  130 +-
 drivers/iio/accel/adxl345_i2c.c                    |    2 +-
 drivers/iio/accel/adxl345_spi.c                    |    2 +-
 drivers/iio/accel/adxl355_core.c                   |   19 +-
 drivers/iio/accel/adxl372.c                        |    2 +-
 drivers/iio/accel/adxl380.c                        |    2 +
 drivers/iio/accel/bma180.c                         |    2 +-
 drivers/iio/accel/bma220_core.c                    |    2 +-
 drivers/iio/accel/bma220_spi.c                     |    2 +-
 drivers/iio/accel/bma400_core.c                    |    2 +-
 drivers/iio/accel/bmc150-accel-core.c              |   15 +-
 drivers/iio/accel/bmc150-accel-i2c.c               |   24 +-
 drivers/iio/accel/bmc150-accel-spi.c               |   16 +-
 drivers/iio/accel/da280.c                          |    4 +-
 drivers/iio/accel/fxls8962af-core.c                |   20 +-
 drivers/iio/accel/hid-sensor-accel-3d.c            |   67 +-
 drivers/iio/accel/kionix-kx022a.c                  |    2 +
 drivers/iio/accel/kxcjk-1013.c                     |   43 +-
 drivers/iio/accel/mc3230.c                         |    8 +-
 drivers/iio/accel/mma7660.c                        |    2 +-
 drivers/iio/accel/mma8452.c                        |  142 +-
 drivers/iio/accel/mma9551.c                        |    4 +-
 drivers/iio/accel/mma9551_core.c                   |   15 +-
 drivers/iio/accel/mma9553.c                        |    4 +-
 drivers/iio/accel/msa311.c                         |    5 +-
 drivers/iio/accel/mxc4005.c                        |    8 +-
 drivers/iio/accel/mxc6255.c                        |    4 +-
 drivers/iio/accel/st_accel_i2c.c                   |    4 +-
 drivers/iio/accel/stk8ba50.c                       |   44 +-
 drivers/iio/adc/Kconfig                            |  121 +-
 drivers/iio/adc/Makefile                           |    6 +
 drivers/iio/adc/ad4030.c                           |   13 +-
 drivers/iio/adc/ad4062.c                           |    2 +-
 drivers/iio/adc/ad4080.c                           |   18 +
 drivers/iio/adc/ad4130.c                           |    7 +-
 drivers/iio/adc/ad4134.c                           |  780 +++-
 drivers/iio/adc/ad4170-4.c                         |    2 +-
 drivers/iio/adc/ad4691.c                           |    4 +-
 drivers/iio/adc/ad7266.c                           |   57 +-
 drivers/iio/adc/ad7298.c                           |    2 +-
 drivers/iio/adc/ad7405.c                           |   28 +-
 drivers/iio/adc/ad7606.c                           |    8 +-
 drivers/iio/adc/ad7606.h                           |    5 -
 drivers/iio/adc/ad7606_par.c                       |    3 +-
 drivers/iio/adc/ad7606_spi.c                       |    3 +-
 drivers/iio/adc/ad7766.c                           |   14 +-
 drivers/iio/adc/ad7768-1.c                         |   10 +-
 drivers/iio/adc/ad7779.c                           |   20 +-
 drivers/iio/adc/ad7791.c                           |   26 +-
 drivers/iio/adc/ad7887.c                           |   36 +-
 drivers/iio/adc/ad799x.c                           |   11 +-
 drivers/iio/adc/ad_sigma_delta.c                   |   17 +-
 drivers/iio/adc/ade9000.c                          |   76 +-
 drivers/iio/adc/at91-sama5d2_adc.c                 |  130 +-
 drivers/iio/adc/at91_adc.c                         |    6 +-
 drivers/iio/adc/cc10001_adc.c                      |   22 +-
 drivers/iio/adc/cros_ec_pwrmon.c                   |  366 ++
 drivers/iio/adc/exynos_adc.c                       |   66 +-
 drivers/iio/adc/hx711.c                            |   20 +-
 drivers/iio/adc/imx93_adc.c                        |    1 -
 drivers/iio/adc/ina2xx-adc.c                       |   17 +-
 drivers/iio/adc/ingenic-x1600-adc.c                |  269 ++
 drivers/iio/adc/ltc2378.c                          |    4 +-
 drivers/iio/adc/ltc2471.c                          |    3 +-
 drivers/iio/adc/ltc2496.c                          |    1 +
 drivers/iio/adc/ltc2497-core.c                     |  212 +-
 drivers/iio/adc/ltc2497.c                          |   47 +-
 drivers/iio/adc/ltc2497.h                          |   44 +-
 drivers/iio/adc/max1027.c                          |    6 +-
 drivers/iio/adc/max34417.c                         |  848 ++++
 drivers/iio/adc/mcp320x.c                          |    2 +-
 drivers/iio/adc/mcp3422.c                          |    8 +
 drivers/iio/adc/mcp3564.c                          |  103 +-
 drivers/iio/adc/meson_saradc.c                     |    2 +
 drivers/iio/adc/mt6359-auxadc.c                    |   94 +-
 drivers/iio/adc/mt6360-adc.c                       |    3 +-
 drivers/iio/adc/mt6397-auxadc.c                    |  394 ++
 drivers/iio/adc/mxs-lradc-adc.c                    |    4 +-
 drivers/iio/adc/nxp-sar-adc.c                      |    3 +-
 drivers/iio/adc/pac1921.c                          |    2 +-
 drivers/iio/adc/pac1934.c                          |   64 +-
 drivers/iio/adc/palmas_gpadc.c                     |  126 +-
 drivers/iio/adc/qcom-spmi-adc5-gen3.c              |   63 +-
 drivers/iio/adc/qcom-spmi-adc5.c                   |    6 +
 drivers/iio/adc/qcom-vadc-common.c                 |   16 +
 drivers/iio/adc/rcar-gyroadc.c                     |    4 +-
 drivers/iio/adc/rockchip_saradc.c                  |   10 +-
 drivers/iio/adc/rohm-bd79112.c                     |  112 +-
 drivers/iio/adc/rzg2l_adc.c                        |   14 +
 drivers/iio/adc/rzt2h_adc.c                        |  330 +-
 drivers/iio/adc/stm32-adc-core.c                   |  108 +-
 drivers/iio/adc/stm32-adc-core.h                   |   21 +
 drivers/iio/adc/stm32-adc.c                        |  617 ++-
 drivers/iio/adc/stm32-dfsdm-adc.c                  |    3 +-
 drivers/iio/adc/sun20i-gpadc-iio.c                 |   20 +-
 drivers/iio/adc/ti-adc081c.c                       |    2 +-
 drivers/iio/adc/ti-adc108s102.c                    |    2 +-
 drivers/iio/adc/ti-adc128s052.c                    |    2 +-
 drivers/iio/adc/ti-adc161s626.c                    |    3 +-
 drivers/iio/adc/ti-ads1015.c                       |   50 +-
 drivers/iio/adc/ti-ads1119.c                       |    2 +-
 drivers/iio/adc/ti-ads112c14.c                     |  225 +-
 drivers/iio/adc/ti-ads1262.c                       | 2136 +++++++++
 drivers/iio/adc/ti-ads131e08.c                     |    2 +-
 drivers/iio/adc/ti-ads7924.c                       |   33 +-
 drivers/iio/adc/ti-tla2528.c                       |  220 +
 drivers/iio/adc/ti-tsc2046.c                       |    3 +-
 drivers/iio/adc/ti_am335x_adc.c                    |    8 +-
 drivers/iio/adc/twl6030-gpadc.c                    |   50 +-
 drivers/iio/adc/versal-sysmon-core.c               |   19 +-
 drivers/iio/adc/versal-sysmon.h                    |    4 +
 drivers/iio/adc/xilinx-ams.c                       |   57 +-
 drivers/iio/adc/xilinx-xadc-core.c                 |  407 +-
 drivers/iio/adc/xilinx-xadc-events.c               |   78 +-
 drivers/iio/adc/xilinx-xadc.h                      |   97 +-
 drivers/iio/addac/ad74115.c                        |    5 +-
 drivers/iio/addac/ad74413r.c                       |    7 +-
 drivers/iio/afe/iio-rescale.c                      |    2 +-
 drivers/iio/buffer/industrialio-buffer-dma.c       |    2 +
 drivers/iio/buffer/industrialio-buffer-dmaengine.c |    5 +-
 drivers/iio/cdc/Kconfig                            |   11 +
 drivers/iio/cdc/Makefile                           |    1 +
 drivers/iio/cdc/fdc1004.c                          |  494 ++
 drivers/iio/chemical/ags02ma.c                     |    6 +
 drivers/iio/chemical/atlas-sensor.c                |    4 +-
 drivers/iio/chemical/ccs811.c                      |    4 +-
 drivers/iio/chemical/ens160_core.c                 |    5 +-
 drivers/iio/chemical/pms7003.c                     |    3 +-
 drivers/iio/chemical/scd30.h                       |    2 +
 drivers/iio/chemical/scd30_core.c                  |    6 +-
 drivers/iio/chemical/sgp30.c                       |    2 +-
 .../common/cros_ec_sensors/cros_ec_sensors_core.c  |   46 +-
 .../iio/common/hid-sensors/hid-sensor-trigger.c    |   38 +-
 .../iio/common/hid-sensors/hid-sensor-trigger.h    |    5 +-
 drivers/iio/common/scmi_sensors/scmi_iio.c         |    7 +-
 drivers/iio/common/ssp_sensors/ssp_dev.c           |    2 +-
 drivers/iio/common/ssp_sensors/ssp_iio.c           |   28 +-
 drivers/iio/common/st_sensors/st_sensors_trigger.c |    2 +-
 drivers/iio/dac/ad5529r.c                          |   29 +-
 drivers/iio/dac/ad5592r.c                          |    2 +-
 drivers/iio/dac/ad5593r.c                          |    2 +-
 drivers/iio/dac/ad5686.h                           |    2 +-
 drivers/iio/dac/ad5766.c                           |    4 +-
 drivers/iio/dac/adi-axi-dac.c                      |    2 +-
 drivers/iio/dac/mcp47a1.c                          |    4 +-
 drivers/iio/dac/rohm-bd79703.c                     |   79 +-
 drivers/iio/dummy/iio_simple_dummy.c               |   10 +
 drivers/iio/frequency/Kconfig                      |   19 +
 drivers/iio/frequency/Makefile                     |    1 +
 drivers/iio/frequency/ad9910-axi-backend.c         |  555 +++
 drivers/iio/frequency/ad9910.c                     |  441 +-
 drivers/iio/frequency/ad9910.h                     |   44 +
 drivers/iio/gyro/adis16080.c                       |   17 +-
 drivers/iio/gyro/adis16130.c                       |   12 +-
 drivers/iio/gyro/adis16136.c                       |   14 +-
 drivers/iio/gyro/adis16260.c                       |    9 +-
 drivers/iio/gyro/adxrs290.c                        |   48 +-
 drivers/iio/gyro/adxrs450.c                        |   19 +-
 drivers/iio/gyro/bmg160_core.c                     |   18 +-
 drivers/iio/gyro/bmg160_i2c.c                      |    2 +-
 drivers/iio/gyro/fxas21002c_core.c                 |  172 +-
 drivers/iio/gyro/hid-sensor-gyro-3d.c              |   70 +-
 drivers/iio/gyro/itg3200_buffer.c                  |    3 +-
 drivers/iio/gyro/mpu3050-core.c                    |  248 +-
 drivers/iio/gyro/st_gyro_buffer.c                  |    1 -
 drivers/iio/gyro/st_gyro_core.c                    |    7 +-
 drivers/iio/gyro/st_gyro_i2c.c                     |    6 +-
 drivers/iio/gyro/st_gyro_spi.c                     |    4 +-
 drivers/iio/health/afe4403.c                       |    9 +-
 drivers/iio/health/afe4404.c                       |   10 +-
 drivers/iio/health/max30102.c                      |   27 +-
 drivers/iio/humidity/am2315.c                      |   21 +-
 drivers/iio/humidity/hdc100x.c                     |   78 +-
 drivers/iio/humidity/hid-sensor-humidity.c         |   48 +-
 drivers/iio/humidity/hts221.h                      |    2 +-
 drivers/iio/humidity/hts221_buffer.c               |    4 +-
 drivers/iio/humidity/hts221_i2c.c                  |    2 +-
 drivers/iio/iio_core.h                             |   75 +-
 drivers/iio/imu/Kconfig                            |   12 +
 drivers/iio/imu/Makefile                           |    1 +
 drivers/iio/imu/adis.c                             |   15 +-
 drivers/iio/imu/adis16475.c                        |   18 +-
 drivers/iio/imu/adis16607.c                        | 1049 +++++
 drivers/iio/imu/adis_buffer.c                      |    2 +
 drivers/iio/imu/bmi160/bmi160.h                    |    8 -
 drivers/iio/imu/bmi160/bmi160_core.c               |   48 +-
 drivers/iio/imu/bmi160/bmi160_i2c.c                |    6 +-
 drivers/iio/imu/bmi160/bmi160_spi.c                |    4 +-
 drivers/iio/imu/bmi270/bmi270_core.c               |   26 +-
 drivers/iio/imu/bmi270/bmi270_i2c.c                |    4 +-
 drivers/iio/imu/bmi323/bmi323_core.c               |   29 +-
 drivers/iio/imu/bmi323/bmi323_i2c.c                |    4 +-
 drivers/iio/imu/bno055/bno055.c                    |   11 +-
 drivers/iio/imu/fxos8700_i2c.c                     |    2 +-
 drivers/iio/imu/fxos8700_spi.c                     |    2 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600.h        |   11 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c  |   19 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c |   18 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_core.c   |   41 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c   |   19 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_temp.c   |   10 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607.h        |  175 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_accel.c  |  202 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_core.c   |  389 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_gyro.c   |   13 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_i2c.c    |    6 +
 drivers/iio/imu/inv_icm42607/inv_icm42607_temp.c   |   12 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_acpi.c         |    7 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_aux.c          |    6 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c         |  114 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_i2c.c          |    4 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_iio.h          |    4 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_magn.c         |   14 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_magn.h         |    5 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_spi.c          |    2 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c      |    4 +
 drivers/iio/imu/kmx61.c                            |   26 +-
 drivers/iio/imu/smi240.c                           |   13 +-
 drivers/iio/imu/smi330/smi330_core.c               |    6 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_buffer.c     |   17 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c       |    8 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c        |    5 +-
 drivers/iio/imu/st_lsm9ds0/st_lsm9ds0_i2c.c        |    2 +-
 drivers/iio/industrialio-backend.c                 |   40 +-
 drivers/iio/industrialio-buffer.c                  |  188 +-
 drivers/iio/industrialio-core.c                    |  711 ++-
 drivers/iio/industrialio-debugfs.c                 |  165 +
 drivers/iio/industrialio-event.c                   |   99 +-
 drivers/iio/industrialio-trigger.c                 |   81 +-
 drivers/iio/inkern.c                               |   14 +-
 drivers/iio/light/Kconfig                          |   25 +-
 drivers/iio/light/Makefile                         |    1 +
 drivers/iio/light/acpi-als.c                       |    4 +-
 drivers/iio/light/adux1020.c                       |  173 +-
 drivers/iio/light/al3010.c                         |    3 +
 drivers/iio/light/al3320a.c                        |    2 +-
 drivers/iio/light/apds9160.c                       |    1 -
 drivers/iio/light/apds9960.c                       |  106 +-
 drivers/iio/light/as73211.c                        |    3 +-
 drivers/iio/light/as7343.c                         |  485 ++
 drivers/iio/light/bh1745.c                         |   35 +-
 drivers/iio/light/cm32181.c                        |   15 +-
 drivers/iio/light/gp2ap002.c                       |   88 +-
 drivers/iio/light/gp2ap020a00f.c                   |  174 +-
 drivers/iio/light/hid-sensor-als.c                 |   59 +-
 drivers/iio/light/hid-sensor-prox.c                |   60 +-
 drivers/iio/light/isl29018.c                       |    6 +-
 drivers/iio/light/isl29125.c                       |   29 +-
 drivers/iio/light/jsa1212.c                        |    2 +-
 drivers/iio/light/ltr501.c                         |  433 +-
 drivers/iio/light/max44000.c                       |   62 +-
 drivers/iio/light/max44009.c                       |   48 +-
 drivers/iio/light/opt3001.c                        |    1 +
 drivers/iio/light/opt4001.c                        |  166 +-
 drivers/iio/light/opt4060.c                        |    7 +-
 drivers/iio/light/pa12203001.c                     |   61 +-
 drivers/iio/light/rpr0521.c                        |   62 +-
 drivers/iio/light/si1145.c                         |    5 +-
 drivers/iio/light/st_uvis25_core.c                 |    2 +-
 drivers/iio/light/stk3310.c                        |   63 +-
 drivers/iio/light/tsl2583.c                        |   27 +-
 drivers/iio/light/tsl2591.c                        |   71 +-
 drivers/iio/light/tsl4531.c                        |   32 +-
 drivers/iio/light/us5182d.c                        |   34 +-
 drivers/iio/light/vcnl4000.c                       |    4 +-
 drivers/iio/light/vcnl4035.c                       |    7 +-
 drivers/iio/light/veml3328.c                       |    4 +-
 drivers/iio/light/veml6031x00.c                    |    2 +
 drivers/iio/light/vl6180.c                         |    4 +-
 drivers/iio/magnetometer/ak8975.c                  |   14 +-
 drivers/iio/magnetometer/als31300.c                |    2 +-
 drivers/iio/magnetometer/bmc150_magn.c             |    1 -
 drivers/iio/magnetometer/hid-sensor-magn-3d.c      |   97 +-
 drivers/iio/magnetometer/mmc35240.c                |    2 +-
 drivers/iio/magnetometer/mmc5633.c                 |   44 +-
 drivers/iio/magnetometer/rm3100-core.c             |   14 +-
 drivers/iio/orientation/hid-sensor-incl-3d.c       |   73 +-
 drivers/iio/orientation/hid-sensor-rotation.c      |   60 +-
 .../iio/position/hid-sensor-custom-intel-hinge.c   |   62 +-
 drivers/iio/potentiometer/Kconfig                  |   10 +-
 drivers/iio/potentiometer/max5487.c                |    6 +-
 drivers/iio/potentiometer/mcp4018.c                |   65 +-
 drivers/iio/potentiostat/lmp91000.c                |   15 +-
 drivers/iio/pressure/Kconfig                       |   18 +-
 drivers/iio/pressure/Makefile                      |    3 +-
 drivers/iio/pressure/abp060mg.c                    |    6 +-
 drivers/iio/pressure/adp810.c                      |    4 +-
 drivers/iio/pressure/bmp280-core.c                 |    4 +-
 drivers/iio/pressure/dps310.c                      |  926 +++-
 drivers/iio/pressure/hid-sensor-press.c            |   65 +-
 drivers/iio/pressure/hp206c.c                      |   10 +-
 drivers/iio/pressure/mpl3115.c                     |    2 +-
 drivers/iio/pressure/mprls0025pa.c                 |    4 +-
 drivers/iio/pressure/ms5611_core.c                 |    4 +-
 drivers/iio/pressure/sdp31.c                       |  243 +
 drivers/iio/pressure/st_pressure_i2c.c             |    2 +-
 drivers/iio/proximity/Kconfig                      |   24 +
 drivers/iio/proximity/Makefile                     |    2 +
 drivers/iio/proximity/aw96103.c                    |   43 +-
 drivers/iio/proximity/irsd200.c                    |    4 +-
 drivers/iio/proximity/isl29501.c                   |   15 +-
 drivers/iio/proximity/sx9310.c                     |   96 +-
 drivers/iio/proximity/sx9324.c                     |   91 +-
 drivers/iio/proximity/sx9360.c                     |  100 +-
 drivers/iio/proximity/sx9500.c                     |    8 +-
 drivers/iio/proximity/sx_common.c                  |   25 +-
 drivers/iio/proximity/tf-luna.c                    |  260 ++
 drivers/iio/proximity/vcnl36829.c                  |  298 ++
 drivers/iio/proximity/vl53l0x-i2c.c                |    2 +-
 drivers/iio/proximity/vl53l1x-i2c.c                |    4 +-
 drivers/iio/sensorhubs/Kconfig                     |    7 +
 drivers/iio/sensorhubs/Makefile                    |    3 +
 drivers/iio/sensorhubs/osf/Kconfig                 |   15 +
 drivers/iio/sensorhubs/osf/Makefile                |    6 +
 drivers/iio/sensorhubs/osf/osf_core.c              |  460 ++
 drivers/iio/sensorhubs/osf/osf_core.h              |   75 +
 drivers/iio/sensorhubs/osf/osf_iio.c               |  288 ++
 drivers/iio/sensorhubs/osf/osf_iio.h               |   22 +
 drivers/iio/sensorhubs/osf/osf_protocol.c          |  215 +
 drivers/iio/sensorhubs/osf/osf_protocol.h          |   99 +
 drivers/iio/sensorhubs/osf/osf_serdev.c            |  151 +
 drivers/iio/sensorhubs/osf/osf_stream.c            |  230 +
 drivers/iio/sensorhubs/osf/osf_stream.h            |   53 +
 drivers/iio/temperature/Kconfig                    |   13 +
 drivers/iio/temperature/Makefile                   |    1 +
 drivers/iio/temperature/hid-sensor-temperature.c   |   43 +-
 drivers/iio/temperature/ltc2983.c                  |   20 +-
 drivers/iio/temperature/max30208.c                 |    2 +-
 drivers/iio/temperature/max30210.c                 |  860 ++++
 drivers/iio/temperature/tmp006.c                   |   22 +-
 drivers/iio/temperature/tsys02d.c                  |   18 +-
 drivers/iio/test/Kconfig                           |   14 +
 drivers/iio/test/Makefile                          |    1 +
 drivers/iio/test/iio-test-channel-write.c          |  360 ++
 drivers/iio/test/iio-test-format.c                 |  137 +-
 drivers/iio/test/iio-test-rescale.c                |   60 +-
 drivers/iio/trigger/iio-trig-hrtimer.c             |   13 +-
 drivers/iio/trigger/iio-trig-loop.c                |   17 +-
 drivers/interconnect/imx/imx.c                     |    2 +-
 drivers/interconnect/mediatek/icc-emi.c            |    3 +-
 drivers/interconnect/qcom/Kconfig                  |   44 +-
 drivers/interconnect/qcom/Makefile                 |    4 +
 drivers/interconnect/qcom/halliday.c               | 1781 +++++++
 drivers/interconnect/qcom/icc-rpm.c                |    2 +-
 drivers/interconnect/qcom/icc-rpmh.c               |    4 +-
 drivers/interconnect/qcom/sm7250.c                 | 1489 ++++++
 drivers/media/pci/mgb4/mgb4_trigger.c              |    2 +-
 drivers/mfd/cros_ec_dev.c                          |    9 +
 drivers/misc/bh1770glc.c                           |    4 +-
 drivers/misc/fastrpc.c                             |  302 +-
 drivers/misc/issei/Makefile                        |    1 +
 drivers/misc/issei/cdev.c                          |   12 +-
 drivers/misc/issei/fw_client.c                     |    5 +
 drivers/misc/issei/host_client.c                   |   70 +
 drivers/misc/issei/host_client.h                   |   12 +
 drivers/misc/issei/hw_heci.c                       |   21 +-
 drivers/misc/issei/issei_dev.h                     |    3 +
 drivers/misc/issei/issei_device.c                  |  269 ++
 drivers/misc/issei/main.c                          |  259 +-
 drivers/misc/issei/pci_heci.c                      |   21 +
 drivers/misc/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c    |   52 +-
 drivers/misc/mei/bus-fixup.c                       |   17 +
 drivers/misc/mei/bus.c                             |   25 +-
 drivers/misc/mei/client.c                          |    4 +-
 drivers/misc/mei/gsc-me.c                          |   10 +-
 drivers/misc/mei/hbm.c                             |   13 +-
 drivers/misc/mei/hw-me-regs.h                      |    1 -
 drivers/misc/mei/hw-me.c                           |    7 +-
 drivers/misc/mei/hw-me.h                           |    3 +-
 drivers/misc/mei/hw-txe.c                          |    2 +-
 drivers/misc/mei/hw.h                              |    1 +
 drivers/misc/mei/init.c                            |  111 +-
 drivers/misc/mei/main.c                            |    4 +
 drivers/misc/mei/mei_dev.h                         |    4 +-
 drivers/misc/mei/pci-csc.c                         |   87 +-
 drivers/misc/mei/pci-me.c                          |    3 +-
 drivers/misc/mei/platform-vsc.c                    |    3 +-
 drivers/misc/sram.c                                |   22 +
 drivers/misc/vmw_vmci/vmci_queue_pair.c            |   27 +-
 drivers/nvmem/core.c                               |   81 +-
 drivers/nvmem/internals.h                          |    6 +
 drivers/nvmem/m24lr.c                              |   19 +-
 drivers/nvmem/qfprom.c                             |   13 +
 drivers/peci/controller/Kconfig                    |   17 +
 drivers/peci/controller/Makefile                   |    1 +
 drivers/peci/controller/peci-starfive.c            |  367 ++
 drivers/peci/cpu.c                                 |    4 +
 drivers/peci/request.c                             |    2 +
 drivers/siox/siox-core.c                           |   13 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |    9 +-
 drivers/spmi/spmi-mtk-pmif.c                       |   66 +-
 drivers/spmi/spmi-pmic-arb.c                       |   67 +-
 drivers/staging/iio/Kconfig                        |    1 -
 drivers/staging/iio/Makefile                       |    1 -
 drivers/staging/iio/adc/Kconfig                    |   18 -
 drivers/staging/iio/adc/Makefile                   |    6 -
 drivers/staging/iio/adc/ad7816.c                   |  464 --
 drivers/staging/iio/addac/adt7316.c                |  134 +-
 drivers/staging/iio/frequency/ad9832.c             |    5 +-
 drivers/staging/iio/frequency/ad9834.c             |   76 +-
 drivers/staging/iio/impedance-analyzer/ad5933.c    |   42 +-
 drivers/uio/uio.c                                  |   24 +-
 drivers/uio/uio_fsl_elbc_gpcm.c                    |    2 +-
 drivers/uio/uio_pdrv_genirq.c                      |    3 +
 drivers/virt/nitro_enclaves/Kconfig                |    3 +
 drivers/virt/nitro_enclaves/ne_misc_dev.c          | 4928 ++++++++++++++++++--
 drivers/virt/nitro_enclaves/ne_misc_dev.h          |  230 +-
 drivers/virt/nitro_enclaves/ne_misc_dev_test.c     |   22 +
 drivers/virt/nitro_enclaves/ne_pci_dev.c           | 1732 ++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h           |  646 ++-
 drivers/w1/masters/ds2482.c                        |    2 +-
 drivers/w1/masters/ds2490.c                        |    6 +-
 drivers/w1/masters/omap_hdq.c                      |    2 +-
 drivers/w1/masters/sgi_w1.c                        |   12 +-
 drivers/w1/slaves/w1_ds28e04.c                     |   18 +-
 drivers/w1/slaves/w1_ds28e17.c                     |    2 +-
 drivers/w1/slaves/w1_therm.c                       |    2 +-
 drivers/w1/w1.c                                    |   40 +-
 drivers/w1/w1_family.c                             |    2 +-
 drivers/w1/w1_int.c                                |   19 +-
 drivers/w1/w1_io.c                                 |    7 +-
 drivers/w1/w1_netlink.c                            |    9 +-
 drivers/w1/w1_netlink.h                            |    2 +-
 .../dt-bindings/iio/adc/mediatek,mt6397-auxadc.h   |    9 +
 .../dt-bindings/interconnect/qcom,halliday-rpmh.h  |  158 +
 .../dt-bindings/interconnect/qcom,sm7250-rpmh.h    |  148 +
 include/linux/comedi/comedidev.h                   |    5 +
 include/linux/coresight.h                          |    6 +-
 include/linux/dma-map-ops.h                        |    7 +
 include/linux/firmware/intel/socfpga-fcs.h         |  168 +
 include/linux/firmware/intel/stratix10-smc.h       |   64 +
 .../linux/firmware/intel/stratix10-svc-client.h    |   16 +-
 include/linux/hid-sensor-hub.h                     |   26 +
 include/linux/iio/adc/qcom-vadc-common.h           |    3 +
 include/linux/iio/backend.h                        |    2 +
 include/linux/iio/buffer_impl.h                    |    3 +
 include/linux/iio/common/cros_ec_sensors_core.h    |   18 +-
 include/linux/iio/common/ssp_sensors.h             |    2 -
 include/linux/iio/consumer.h                       |    2 +-
 include/linux/iio/iio-gts-helper.h                 |    4 +-
 include/linux/iio/iio.h                            |   16 +-
 include/linux/iio/imu/adis.h                       |   26 +-
 include/linux/iio/sysfs.h                          |    9 -
 include/linux/iio/types.h                          |    3 +
 include/linux/issei_device.h                       |   31 +
 include/linux/kstrtox.h                            |    4 +-
 include/linux/math.h                               |    7 +
 include/linux/mei_cl_bus.h                         |    2 +
 include/linux/mhi.h                                |   14 +
 include/linux/nvmem-consumer.h                     |    3 +
 include/linux/platform_data/ad7266.h               |   50 -
 include/linux/platform_data/ad7791.h               |   18 -
 include/linux/platform_data/ad7887.h               |   21 -
 include/linux/pwrseq/consumer.h                    |    6 +
 include/linux/sched/user.h                         |    2 +-
 include/linux/unaligned.h                          |   27 +
 include/linux/units.h                              |    2 +
 include/linux/w1.h                                 |    9 +-
 include/linux/zlib.h                               |   35 +-
 include/linux/zutil.h                              |   16 +-
 include/uapi/linux/nitro_enclaves.h                | 1184 ++++-
 include/uapi/misc/socfpga-fcs-crypto.h             |  136 +
 kernel/dma/contiguous.c                            |   36 +
 lib/kstrtox.c                                      |  131 +-
 lib/test-kstrtox.c                                 |  246 +-
 lib/zlib_deflate/deflate.c                         |  496 +-
 lib/zlib_deflate/deftree.c                         |  219 +-
 lib/zlib_deflate/defutil.h                         |   44 +-
 samples/nitro_enclaves/ne_ioctl_sample.c           |   10 +-
 tools/counter/counter_watch_events.c               |   51 +-
 tools/iio/iio_generic_buffer.c                     |   17 +-
 tools/iio/iio_utils.c                              |    7 +-
 621 files changed, 41440 insertions(+), 7159 deletions(-)
 delete mode 100644 Documentation/ABI/testing/sysfs-bus-iio-potentiometer-mcp4531
 create mode 100644 Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
 create mode 100644 Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,max34417.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ingenic,x1600-adc.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ti,ads1262.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ti,tla2528.yaml
 delete mode 100644 Documentation/devicetree/bindings/iio/adc/xilinx-xadc.txt
 create mode 100644 Documentation/devicetree/bindings/iio/adc/xlnx,xadc.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/cdc/ti,fdc1004.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/frequency/adi,ad9910-axi-backend.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/imu/adi,adis16607.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/light/ams,as7343.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/opensensorfusion,osf.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/potentiometer/adi,ad5246-005.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/sensirion,sdp31.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/benewake,tf-luna.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/vishay,vcnl36829.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/temperature/adi,max30210.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,halliday-rpmh.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm7250-rpmh.yaml
 create mode 100644 Documentation/devicetree/bindings/peci/starfive,jhb100-peci.yaml
 create mode 100644 Documentation/iio/ad4134.rst
 create mode 100644 Documentation/iio/ads112c14.rst
 create mode 100644 Documentation/iio/max34417.rst
 create mode 100644 Documentation/iio/open-sensor-fusion.rst
 create mode 100644 Documentation/misc-devices/socfpga-fcs.rst
 create mode 100644 drivers/firmware/socfpga-fcs-core.c
 create mode 100644 drivers/firmware/socfpga-fcs.c
 create mode 100644 drivers/iio/adc/cros_ec_pwrmon.c
 create mode 100644 drivers/iio/adc/ingenic-x1600-adc.c
 create mode 100644 drivers/iio/adc/max34417.c
 create mode 100644 drivers/iio/adc/mt6397-auxadc.c
 create mode 100644 drivers/iio/adc/ti-ads1262.c
 create mode 100644 drivers/iio/adc/ti-tla2528.c
 create mode 100644 drivers/iio/cdc/fdc1004.c
 create mode 100644 drivers/iio/frequency/ad9910-axi-backend.c
 create mode 100644 drivers/iio/frequency/ad9910.h
 create mode 100644 drivers/iio/imu/adis16607.c
 create mode 100644 drivers/iio/industrialio-debugfs.c
 create mode 100644 drivers/iio/light/as7343.c
 create mode 100644 drivers/iio/pressure/sdp31.c
 create mode 100644 drivers/iio/proximity/tf-luna.c
 create mode 100644 drivers/iio/proximity/vcnl36829.c
 create mode 100644 drivers/iio/sensorhubs/Kconfig
 create mode 100644 drivers/iio/sensorhubs/Makefile
 create mode 100644 drivers/iio/sensorhubs/osf/Kconfig
 create mode 100644 drivers/iio/sensorhubs/osf/Makefile
 create mode 100644 drivers/iio/sensorhubs/osf/osf_core.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_core.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_iio.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_iio.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_protocol.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_protocol.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_serdev.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_stream.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_stream.h
 create mode 100644 drivers/iio/temperature/max30210.c
 create mode 100644 drivers/iio/test/iio-test-channel-write.c
 create mode 100644 drivers/interconnect/qcom/halliday.c
 create mode 100644 drivers/interconnect/qcom/sm7250.c
 create mode 100644 drivers/misc/issei/issei_device.c
 create mode 100644 drivers/peci/controller/peci-starfive.c
 delete mode 100644 drivers/staging/iio/adc/Kconfig
 delete mode 100644 drivers/staging/iio/adc/Makefile
 delete mode 100644 drivers/staging/iio/adc/ad7816.c
 create mode 100644 include/dt-bindings/iio/adc/mediatek,mt6397-auxadc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,halliday-rpmh.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm7250-rpmh.h
 create mode 100644 include/linux/firmware/intel/socfpga-fcs.h
 create mode 100644 include/linux/issei_device.h
 delete mode 100644 include/linux/platform_data/ad7266.h
 delete mode 100644 include/linux/platform_data/ad7791.h
 delete mode 100644 include/linux/platform_data/ad7887.h
 create mode 100644 include/uapi/misc/socfpga-fcs-crypto.h
