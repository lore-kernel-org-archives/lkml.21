Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144140;
	b=VGLtndvKoZecW4G2yYeJW1MChspk8F0nZQi6QYHrSwBn6cNFU/u8O6bi1SJA/+fyBsr+
	 C36ldrK3p6BRQjSqMYXJGYP8uNyS321bY5oQv4CDMVDNETgOhRDMgCjMY0L0Y+WANAOiV
	 vSrUVqgDmVXBiRNqqDCsF2hTglveQ06j34jq6z+hbfSbdy8vqmjg/59AR8LyOBhSq3kAD
	 Vk73Dq2bSKuW1bLc683VhYYa2yQcjRsQcJlpWJF1jf04N3g5KTZFeD3+HjCOdni9kyhr2
	 X2ccXGN+WdX7yU20jrpA6nOr99epy2FEWJIirntZwVk6MU7sR5Q482+DxnmViAXi8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7nk6xFFJZZkm/qpdH1MS12+N/NSsAnXA4IP/u/WOk04=;
	b=kWlQ+BNJIuOJ8qKYH3geX0GfarEvku8UPhatINmqblPgFThvA6CCdehX//7hPsQEmosX
	 0Y+ZXu0yudVMhGc3Wm3oTs02NxtwhVXtX0T6JOGhoJVTQGofOXM2Ke/EdvU7AUmkOizfV
	 uldp6NOOKQ0zJxx7J49e23t3EHL+yWws7/He0igsV6n/4G11A+TWTxe7dJCL23ADKGvjq
	 SDCqKLQI4wjTS98RJaYZ1jVzqZjzKe71fOBTs00rtJTaHWCJArPnSUhuI85a2ypzR2/x0
	 gSQDiA0agZ1vOVUTbZ58Onw5ST5Ges3VZUZJq9a74YuasGAbzEM9zT8ck1J+a3KSIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bgbc6yPW;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5636860A2602
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5636860A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bgbc6yPW
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5422138a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144139; x=1796748939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nk6xFFJZZkm/qpdH1MS12+N/NSsAnXA4IP/u/WOk04=;
        b=Bgbc6yPW7S8cTe6y6QBcQ22Fn0y0K7+5sLa6S4OvlOpQWeqRkTJW4+HjmmvOsqyNAM
         pV6oRWYnK/ivOyn/Y96qHMz7b+V3sODF7K351Wgl1lLLWgn3+aCOhnkxeYNePwmmBxqX
         s7RKXL7Vya5CohrVSiwOo5739Vvk4Pqnntap4GZAjR/eqvjd7E8dH3U39Oa9tCbH2SY6
         IutASlxshJP9JENLJ+4KQKkNoQLKqP29y6zIewmfZeH/3CRRhoNQfwT4oClt/1TRcIDk
         b7NO5Diyd6lQuaWYefuta+ajtrrkjvhEpv7JNMs16P2aEftDcXqlvwP0uiVSTi2dbh2G
         A4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144139; x=1796748939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7nk6xFFJZZkm/qpdH1MS12+N/NSsAnXA4IP/u/WOk04=;
        b=0K8IMEOgHWJNQTwGPDncyZxxLeAWMdoKX/7llWgQVOknP65Yo4KAD6bhpN1YbERW4I
         BS9OpX7Mv0LbYPrEaWCc8NBvrOYy8B9QwbFgcvi6mdxfFFpWR1Q19U2vrBWFjPRNRjdf
         bV4avLmDAXPbzCUPFw5uOLycfp9S/gC/8hY4gdYUNTPXT0mw2KGMCUhuFatxW5KwI/uS
         Mpi51U1MONXXRfKG81WGVcDTdhX0CEMJTTdZL0uihoj3qRbIxQD4uKN/WFHGSsPgC3zL
         x72rWfLYMZW7amoQiV8xU2brEz883zM7CRzULjCisMzRluDd6wS1v5TIluhXkZoNwYLr
         svjQ==
X-Forwarded-Encrypted: i=1; AL+hErHwVYWvam1/g/zFg+RcLJZcTHLZOYwcnLcsbWcoiarFzzwNEkz1nI301qxIFaOrBtG3P8OJNSikFDcHlTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hseyYGlcHv/norvqZPDn0XWa92a+TZ7e/zVn4JYQm9qWXyo5S
	8Yloxd0DqhQUmCvcfIaMyy4vUg0y4NRW0iyDAtKMRtYURTDUNKdwqQwL
X-Gm-Gg: AZFdTZcCIy+oB/sTuUc8ooGu0XjBlWzKMbo9cu/lNhJ3cZpSd3OE4S8akkv+v+uqppH
	bCH13Qu5wIftPrh5kjjjYoa/WnyYDyyL7KF7CS9+EChjdcRySqvlaNs+pPbHJMCuQa1eQB2a/YB
	ybI3q+69K9nTw4fpoIvWUpQ7TOSKLiZZRGHAS3+fZIsONkJjzopnsXW3miGWQOqHrs86yQ1wERl
	y3xFbD9G3Ta7XfisJPYgH0iKlbrNZIihMek/9Gb2BhCfDspQlW2aqKCzMMswnZFe+gPriLw8nRX
	9HpwRDela6V0cUMW945C3Z7aH3b/8Ie6S7FfkEmjNI4RDRLvWnk0Rkdjt7/jCA8mh2nPko4YYN6
	thKzL25xr7zyPgWHXzHeCxC9GZhC1j5EApi1xUJOAFLqZFqaEsBCWcvtVIK9Hwqwz72KybZDuSg
	MJxdOEd3YFG3cd6YxxuccjqGvVuVBZQXMZc9s+uAi8ZA4azr5O+reXvUZ0sTzJt5lk3z7HFEjPN
	B6nBuZ2uFdcOVMD5zBPJ5zvWhWShOwtomsrUOWYSVKmherUZHJ7xnA6FbQiA5bU8kBpvk5RLoxq
	a9v5OET0jyrhapNc5fIivrsNw0W03SqBDzE/Rv6tvcjdmaj6hexn7OZCIHvoA3iGEmq5
X-Received: by 2002:a17:90b:3e8a:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b58d102a71mr5541126a91.44.1796144139376;
        Tue, 01 Dec 2026 08:55:39 -0800 (PST)
Received: from localhost.localdomain ([36.68.98.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm29159174a91.2.2026.12.01.08.55.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:55:38 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
Date: Tue,  1 Dec 2026 23:55:08 +0700
Message-ID: <20261201165508.39336-5-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a Rust driver for the ams AS5600 12-bit magnetic rotary position
sensor.

Expose the raw angle and scale through the IIO sysfs interface in direct
mode. Read the status register before each angle sample and return
ENODATA when the magnet-detected bit is clear. Serialize the status and
angle transaction sequence with a mutex and propagate I2C transport
errors directly to userspace.

Capture a bound I2C client reference during probe and store it in the
IIO private data. The registered IIO device carries the same bound
lifetime, keeping the client valid throughout read_raw callbacks.

The AS5600 stores the raw angle with the high byte at register 0x0c.
Use the byte-swapped SMBus word helper and mask the result to 12 bits.

Add usize bit and mask helpers for constructing the IIO channel
information mask.

Suggested-by: Shuai Liu <847807867@qq.com>
Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
Co-developed-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 drivers/iio/position/Kconfig   |  11 ++
 drivers/iio/position/Makefile  |   1 +
 drivers/iio/position/as5600.rs | 193 +++++++++++++++++++++++++++++++++
 rust/kernel/bits.rs            |  29 +++++
 4 files changed, 234 insertions(+)
 create mode 100644 drivers/iio/position/as5600.rs

diff --git a/drivers/iio/position/Kconfig b/drivers/iio/position/Kconfig
index 1576a6380b53..7c278f82f53d 100644
--- a/drivers/iio/position/Kconfig
+++ b/drivers/iio/position/Kconfig
@@ -6,6 +6,17 @@
 
 menu "Linear and angular position sensors"
 
+config AS5600
+	tristate "ams AS5600 magnetic rotary position sensor"
+	depends on IIO=y && I2C=y && RUST
+	help
+	  Support for the ams OSRAM AS5600 12-bit magnetic rotary
+	  position sensor. Provides in_angl_raw (0-4095) and
+	  in_angl_scale (radians per LSB) via sysfs.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called as5600.
+
 config IQS624_POS
 	tristate "Azoteq IQS624/625 angular position sensors"
 	depends on MFD_IQS62X || COMPILE_TEST
diff --git a/drivers/iio/position/Makefile b/drivers/iio/position/Makefile
index d70902f2979d..2d26f6d6ace3 100644
--- a/drivers/iio/position/Makefile
+++ b/drivers/iio/position/Makefile
@@ -4,5 +4,6 @@
 
 # When adding new entries keep the list in alphabetical order
 
+obj-$(CONFIG_AS5600) += as5600.o
 obj-$(CONFIG_HID_SENSOR_CUSTOM_INTEL_HINGE) += hid-sensor-custom-intel-hinge.o
 obj-$(CONFIG_IQS624_POS)	+= iqs624-pos.o
diff --git a/drivers/iio/position/as5600.rs b/drivers/iio/position/as5600.rs
new file mode 100644
index 000000000000..26a9d5bb7395
--- /dev/null
+++ b/drivers/iio/position/as5600.rs
@@ -0,0 +1,193 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (C) 2026 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
+//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
+//!
+//! Exposes `in_angl_raw` and `in_angl_scale` through the IIO sysfs interface
+//! in `INDIO_DIRECT_MODE`.
+//!
+//! Datasheet: AS5600, document DS000365.
+
+use kernel::{
+    bindings::{
+        iio_chan_info_enum_IIO_CHAN_INFO_RAW,
+        iio_chan_info_enum_IIO_CHAN_INFO_SCALE,
+        iio_chan_spec,
+        iio_chan_type_IIO_ANGL,
+        INDIO_DIRECT_MODE, //
+    },
+    bits::{
+        bit_u8,
+        bit_usize,
+        genmask_u16, //
+    },
+    device::{
+        Bound,
+        Core, //
+    },
+    error::code::ENODATA,
+    i2c::{
+        DeviceId,
+        Driver,
+        I2cClient,
+        IdTable, //
+    },
+    i2c_device_table,
+    iio::{
+        Device,
+        IioChanInfo,
+        IioDriver,
+        IioVal,
+        Registered, //
+    },
+    io::Io,
+    module_i2c_driver,
+    of,
+    of_device_table,
+    prelude::*,
+    sync::{
+        new_mutex,
+        Mutex, //
+    }, //
+};
+
+const AS5600_REG_STATUS: u8 = 0x0B;
+const AS5600_REG_RAW_ANGLE_H: u8 = 0x0C;
+
+const AS5600_STATUS_MD: u8 = bit_u8(5);
+const AS5600_RAW_ANGLE_MASK: u16 = genmask_u16(0..=11);
+
+module_i2c_driver! {
+    type: As5600,
+    name: "as5600",
+    authors: ["Muchamad Coirul Anwar"],
+    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
+    license: "GPL",
+}
+
+i2c_device_table!(
+    I2C_TABLE,
+    <As5600 as Driver>::IdInfo,
+    [(DeviceId::new(c"as5600"), ())]
+);
+
+of_device_table!(
+    OF_TABLE,
+    <As5600 as Driver>::IdInfo,
+    [(of::DeviceId::new(c"ams,as5600"), ())]
+);
+
+struct As5600Channels([iio_chan_spec; 1]);
+
+// SAFETY: `iio_chan_spec` is a plain C struct with no interior mutability.
+// All pointer fields (`event_spec`, `ext_info`, `extend_name`, etc.) are
+// NULL - set via `zeroed()` and never reassigned - so no shared mutable
+// state exists behind them. The static is a compile-time constant with no
+// `&mut` access path, making concurrent shared access safe.
+unsafe impl Sync for As5600Channels {}
+
+static AS5600_CHANNELS: As5600Channels = As5600Channels({
+    // SAFETY: `iio_chan_spec` is a repr(C) struct where all-zeroes is valid
+    // (integers default to 0, pointers to NULL).
+    let mut chan: iio_chan_spec = unsafe { core::mem::zeroed() };
+    chan.type_ = iio_chan_type_IIO_ANGL;
+    chan.info_mask_separate = bit_usize(iio_chan_info_enum_IIO_CHAN_INFO_RAW)
+        | bit_usize(iio_chan_info_enum_IIO_CHAN_INFO_SCALE);
+    [chan]
+});
+
+#[pin_data]
+struct As5600Priv<'a> {
+    client: &'a I2cClient<Bound>,
+    #[pin]
+    io_lock: Mutex<()>,
+}
+
+// SAFETY: AS5600_CHANNELS contains one valid, immutable IIO_ANGL channel
+// exposing only RAW and SCALE. It has no event or extension callbacks,
+// and all optional pointer fields are null.
+unsafe impl IioDriver for As5600Priv<'_> {
+    fn read_raw(&self, _chan: *const iio_chan_spec, info: IioChanInfo) -> Result<IioVal> {
+        match info {
+            IioChanInfo::Raw => {
+                let _guard = self.io_lock.lock();
+                let client = self.client;
+
+                let io = client.smbus_io();
+                // Read status register to verify magnet presence before
+                // reading the angle.
+                let status = io.try_read8(usize::from(AS5600_REG_STATUS))?;
+
+                if (status & AS5600_STATUS_MD) == 0 {
+                    return Err(ENODATA);
+                }
+
+                // Word read at register 0x0C returns big-endian data.
+                // smbus_read_word_swapped() handles the byte swap.
+                let raw = client.smbus_read_word_swapped(AS5600_REG_RAW_ANGLE_H)?;
+                let angle = raw & AS5600_RAW_ANGLE_MASK;
+                Ok(IioVal::Int(i32::from(angle)))
+            }
+            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
+            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
+        }
+    }
+
+    fn channels(&self) -> &'static [iio_chan_spec] {
+        &AS5600_CHANNELS.0
+    }
+}
+
+struct As5600;
+
+#[pin_data]
+struct As5600Data<'bound> {
+    _iio_dev: Device<'bound, As5600Priv<'bound>, Registered>,
+}
+
+impl Driver for As5600 {
+    type IdInfo = ();
+    type Data<'bound> = As5600Data<'bound>;
+
+    const I2C_ID_TABLE: Option<IdTable<Self::IdInfo>> = Some(&I2C_TABLE);
+    const OF_ID_TABLE: Option<of::IdTable<Self::IdInfo>> = Some(&OF_TABLE);
+
+    // `try_pin_init!` returns a concrete anonymous type that may expose more
+    // bounds than the trait signature declares (e.g. auto-traits like `Send`).
+    // This refinement of the RPITIT return type is intentional.
+    #[allow(refining_impl_trait)]
+    fn probe<'bound>(
+        dev: &'bound I2cClient<Core<'_>>,
+        _id_info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        try_pin_init!(As5600Data {
+            _iio_dev: {
+                // Deref coercion: I2cClient<Core<'_>> -> I2cClient<Bound>.
+                let client: &'bound I2cClient<Bound> = dev;
+
+                let priv_init = pin_init!(As5600Priv {
+                    client,
+                    io_lock <- new_mutex!(()),
+                });
+
+                let unregistered =
+                    Device::build_device(dev.as_ref(), c"as5600", INDIO_DIRECT_MODE, priv_init)?;
+
+                // SAFETY:
+                // - The returned `Device` is stored directly inside `As5600Data<'bound>`,
+                //   which `i2c::Adapter` owns via `set_drvdata()` and drops in
+                //   `post_unbind_rust` (both on unbind and on post-probe failure in
+                //   `really_probe()`); it is never leaked or exposed to safe callers.
+                // - Dropping `As5600Data<'bound>` runs `iio_device_unregister()` before
+                //   destroying `As5600Priv<'bound>` and before `'bound` ends (`dev->driver`
+                //   and `i2c_client` remain valid until after `post_unbind_rust`).
+                // - `LocalModule` is this module (`as5600`), which defines `As5600Priv`,
+                //   `AS5600_CHANNELS`, and `c"as5600"`; `module_i2c_driver!` unregisters
+                //   the I2C driver (unbinding all devices) before module unload.
+                // - Nothing else holds a raw pointer to unregister or free this `iio_dev`.
+                unsafe {
+                    unregistered.register(kernel::module::this_module::<crate::LocalModule>())?
+                }
+            }
+        })
+    }
+}
diff --git a/rust/kernel/bits.rs b/rust/kernel/bits.rs
index 2daead125626..a6537a668dd6 100644
--- a/rust/kernel/bits.rs
+++ b/rust/kernel/bits.rs
@@ -41,6 +41,7 @@ pub const fn [<bit_ $ty>](n: u32) -> $ty {
 impl_bit_fn!(u32);
 impl_bit_fn!(u16);
 impl_bit_fn!(u8);
+impl_bit_fn!(usize);
 
 macro_rules! impl_genmask_fn {
     (
@@ -203,3 +204,31 @@ pub const fn [<genmask_ $ty>](range: RangeInclusive<u32>) -> $ty {
     /// assert_eq!(genmask_u8(0..=7), u8::MAX);
     /// ```
 );
+
+impl_genmask_fn!(
+    usize,
+    /// # Examples
+    ///
+    /// ```
+    /// # #![expect(clippy::reversed_empty_ranges)]
+    /// # use kernel::bits::genmask_checked_usize;
+    /// assert_eq!(genmask_checked_usize(0..=0), Some(0b1));
+    /// assert_eq!(genmask_checked_usize(0..=3), Some(0b1111));
+    /// assert_eq!(genmask_checked_usize(1..=3), Some(0b1110));
+    ///
+    /// // `200` is out of the supported bit range on all platforms.
+    /// assert_eq!(genmask_checked_usize(0..=200), None);
+    ///
+    /// // Invalid range where the start is bigger than the end.
+    /// assert_eq!(genmask_checked_usize(5..=2), None);
+    /// ```
+    ,
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::bits::genmask_usize;
+    /// assert_eq!(genmask_usize(0..=0), 0b1);
+    /// assert_eq!(genmask_usize(0..=3), 0b1111);
+    /// assert_eq!(genmask_usize(1..=3), 0b1110);
+    /// ```
+);
-- 
2.50.0

