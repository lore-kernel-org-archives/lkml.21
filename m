Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000024;
	b=Q25RPuWHlwosEWGcelFIXFy3YwI1WQMTr0OAnRPOz6BWYSS/LoBaySZhKjjG+CIrPQh+
	 j6RZNyT6+2FnEyCe4hNRxuLkP2TF57vG80Y2EvFI+i4mmapfm2ZT9fmbC8Rg3TLCmW1MP
	 vihqExbya0t64l8jd7NFSP5l7f/kusuoDXAZsgIzXwXmIZKcH3BBP/XneYl3yrIsZ+yqJ
	 Y6xSvtnA7h10XxglplOJoWzOCLTWJk1Rx14ZuHFmN7ur2bWHYFIHe3n1ihtrzntZHuqUx
	 OYJIywAN1fYmgzADaZzOcCh5fIQLNre9XUATHWeVArAp/rAqm5ZGEMuVJ8LvWlPBMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=nSftRofJ52fcTJ7K3vcs0AvtlRp9X1rGS9TsXTobmLA=;
	b=ZqBsnsPU7fHf8RT4+xWBqBmKm1OzRGvuzCnxW/E0EgGqVMWCy9nOfYncFd8sa1WTcRux
	 2cs5T54FrlG3h4x0nB/nnHTpzFk9SBY3x3pNsOXALYUOoyCQ+A/lP6+TJ6ngDnL5okCHX
	 mqf5hLk1LnPQqgEp6widxvma8ndW5qteV7JwGq9xoUQ6Fcq+qHYSRMfoBnBi8/JzJXrKA
	 2VKKL6PYLkIPvjKM67k2kB0ZXbNxDGO0a9IhwecPvr8ApenakYDIPcfywlU7N0GuT//s/
	 whkS1khSO8R2HwQkWN2AO/8bRXEXfJhCUoyVT6C0XqK0Z+9lFDA2uWEgesIaqH5OrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVRFvC44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62067606A31D;
	Fri, 11 Dec 2026 14:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVRFvC44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6553A1F01562;
	Fri, 11 Dec 2026 14:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000024;
	bh=nSftRofJ52fcTJ7K3vcs0AvtlRp9X1rGS9TsXTobmLA=;
	h=Date:From:To:Cc:Subject;
	b=cVRFvC44U9TfJJP8baZSR+oQEGx8oxAbNkFkbWtKGgeM7KbyQnHVON/Y8SI0VpMQ3
	 so0THb8vU6iNIz1ttsaSmXgWLcF1FXwYvfdSHdKkROM6NCst9Yu58J7EaquELJvkhh
	 iu2Xe1YlhIWIbnslT+sR4Ikes7jhAoyar6JgPNSaFUmu7RexcEj7RlXurLHtbWdgMP
	 9EF0wTQuxyq4BW07jocyvF+attfnLcN7WOq6cDM6Fhkm4advv765JtJen4QV4fUwyf
	 hvAHt5/186nrLoXhGIpMf0H9LTW2QGYZc1FCiZfnY7i1tzDKSaZ3IzDC4KA3oV0wg9
	 O1LlPWLk8POwQ==
Date: Fri, 11 Dec 2026 14:40:19 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: linux-next: manual merge of the tty tree with the driver-core tree
Message-ID: <axwLU9vcC7BlIzTi@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ez8zmCWOhPKNgYRr"
Content-Disposition: inline


--ez8zmCWOhPKNgYRr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tty tree got a conflict in:

  rust/kernel/serdev.rs

between commit:

  f8b96c650fa2e ("rust: serdev: remove the unbind() callback")

=66rom the driver-core tree and commit:

  055cd1f3e1b7d ("rust: serdev: Simplify callbacks")

=66rom the tty tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined rust/kernel/serdev.rs
index fd998b68b74f3,0cd10dedd171a..0000000000000
--- a/rust/kernel/serdev.rs
+++ b/rust/kernel/serdev.rs
@@@ -13,24 -13,19 +13,19 @@@ use crate::
          to_result,
          VTABLE_DEFAULT_ERROR, //
      },
-     new_mutex,
      of,
      prelude::*,
-     sync::{
-         aref::AlwaysRefCounted,
-         Mutex, //
+     sync::aref::AlwaysRefCounted,
+     time::{
+         Delta,
+         Jiffy, //
      },
-     time::Jiffies,
-     types::{
-         Opaque,
-         ScopeGuard, //
-     }, //
+     types::Opaque, //
  };
 =20
  use core::{
-     cell::UnsafeCell,
      marker::PhantomData,
-     mem::{offset_of, MaybeUninit},
+     mem::offset_of,
      ptr::NonNull, //
  };
 =20
@@@ -81,6 -76,7 +76,6 @@@ unsafe impl<T: Driver> driver::Registra
          unsafe {
              (*sdrv.get()).driver.name =3D name.as_char_ptr();
              (*sdrv.get()).probe =3D Some(Self::probe_callback);
 -            (*sdrv.get()).remove =3D Some(Self::remove_callback);
              (*sdrv.get()).driver.of_match_table =3D of_table;
              (*sdrv.get()).driver.acpi_match_table =3D acpi_table;
          }
@@@ -95,53 -91,36 +90,36 @@@
      }
  }
 =20
- #[doc(hidden)]
- #[pin_data(PinnedDrop)]
- pub struct PrivateData<'bound, T: Driver> {
+ struct OpenGuard<'bound> {
      sdev: &'bound Device<device::Bound>,
-     #[pin]
-     driver: UnsafeCell<MaybeUninit<T::Data<'bound>>>,
-     open: UnsafeCell<bool>,
-     /// Whether `receive_buf_callback` is allowed to call `Driver::receiv=
e`.
-     ///
-     /// If locked, the receive_buf_callback will be blocked on data recep=
tion.
-     /// This is the case while the driver is being probed or while [`Priv=
ateData`] is being dropped.
-     /// This is necessary, because we need to open the serdev device befo=
re the driver has been
-     /// probed in order to allow it to be configured, which allows `recei=
ve_buf_callback` to be
-     /// called. Thus we need to block data until probe completes and the =
driver data becomes
-     /// initialized.
-     ///
-     /// If unlocked and true, the receive_buf_callback will forward the d=
ata to
-     /// `Driver::receive`. This is the normal state of operation.
-     ///
-     /// If unlocked and false, the receive_buf_callback will throw away t=
he data.
-     /// This is only the case, if the serdev device is open and
-     /// - the driver returned an error in probe
-     /// or
-     /// - the driver data already has been dropped, because it was unboun=
d.
-     #[pin]
-     active: Mutex<bool>,
  }
 =20
- #[pinned_drop]
- impl<T: Driver> PinnedDrop for PrivateData<'_, T> {
-     fn drop(self: Pin<&mut Self>) {
-         let mut active =3D self.active.lock();
-         if *active {
-             // SAFETY:
-             // - We have exclusive access to `self.driver`.
-             // - `self.driver` is guaranteed to be initialized.
-             unsafe { (*self.driver.get()).assume_init_drop() };
-             *active =3D false;
-         }
-         drop(active);
+ impl Drop for OpenGuard<'_> {
+     fn drop(&mut self) {
+         // SAFETY:
+         // - `self.sdev.as_raw()` is guaranteed to be a pointer to a valid
+         //   `struct serdev_device`.
+         // - The existence of self proves that the device is open.
+         unsafe { bindings::serdev_device_close(self.sdev.as_raw()) };
+     }
+ }
 =20
-         // SAFETY: We have exclusive access to `self.open`.
-         if unsafe { *self.open.get() } {
-             // SAFETY: `self.sdev.as_raw()` is guaranteed to be a pointer=
 to a valid
-             // `struct serdev_device`.
-             unsafe { bindings::serdev_device_close(self.sdev.as_raw()) };
-         }
+ #[doc(hidden)]
+ #[pin_data]
+ pub struct PrivateData<'bound, T: Driver> {
+     #[pin]
+     driver: T::Data<'bound>,
+     open: OpenGuard<'bound>,
+ }
+=20
+ impl<'bound, T: Driver> PrivateData<'bound, T> {
+     #[inline]
+     fn driver_data(self: Pin<&Self>) -> Pin<&T::Data<'bound>> {
+         // SAFETY: We treat the result as pinned.
+         let inner =3D unsafe { Pin::into_inner_unchecked(self) };
+=20
+         // SAFETY: `self.driver` is pinned.
+         unsafe { Pin::new_unchecked(&inner.driver) }
      }
  }
 =20
@@@ -166,54 -145,59 +144,41 @@@ impl<T: Driver> Adapter<T>=20
 =20
          from_result(|| {
              sdev.as_ref().set_drvdata(try_pin_init!(PrivateData::<T> {
-                 sdev: &**sdev,
-                 driver: MaybeUninit::<T::Data<'_>>::zeroed().into(),
-                 open: false.into(),
-                 active <- new_mutex!(false),
+                 open: {
+                     // SAFETY:
+                     // - `sdev.as_raw()` is guaranteed to be a valid poin=
ter to
+                     //   `serdev_device`.
+                     // - It is safe to call before open.
+                     unsafe { bindings::serdev_device_set_client_ops(sdev.=
as_raw(), Self::OPS) };
+=20
+                     // SAFETY: `sdev.as_raw()` is guaranteed to be a vali=
d pointer to
+                     // `serdev_device`.
+                     unsafe { bindings::serdev_device_pause_rx(sdev.as_raw=
()) };
+=20
+                     // SAFETY: `sdev.as_raw()` is guaranteed to be a vali=
d pointer to
+                     // `serdev_device`.
+                     to_result(unsafe { bindings::serdev_device_open(sdev.=
as_raw()) })?;
+=20
+                     OpenGuard { sdev }
+                 },
+                 driver <- T::probe(sdev, info),
              }))?;
-             // SAFETY: We just set drvdata to `PrivateData<'_, T>`.
-             let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<=
PrivateData<'_, T>>() };
-             let private_data =3D ScopeGuard::new_with_data(private_data, =
|_| {
-                 // SAFETY: We just set drvdata to `PrivateData<'_, T>`.
-                 drop(unsafe { sdev.as_ref().drvdata_obtain::<PrivateData<=
'_, T>>() });
-             });
-             let mut active =3D private_data.active.lock();
 =20
              // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointe=
r to `serdev_device`.
-             unsafe { bindings::serdev_device_set_client_ops(sdev.as_raw()=
, Self::OPS) };
+             unsafe { bindings::serdev_device_resume_rx(sdev.as_raw()) };
 =20
-             // SAFETY: The serial device bus only ever calls the probe ca=
llback with a valid pointer
-             // to a `serdev_device`.
-             to_result(unsafe { bindings::serdev_device_open(sdev.as_raw()=
) })?;
-=20
-             // SAFETY: We have exclusive access to `private_data.open`.
-             unsafe { *private_data.open.get() =3D true };
-=20
-             let data =3D T::probe(sdev, info);
-=20
-             // SAFETY: We have exclusive access to `private_data.driver`.
-             let driver =3D unsafe { &mut *private_data.driver.get() };
-             // SAFETY:
-             // - `driver.as_mut_ptr()` is a valid pointer to uninitialize=
d data.
-             // - `private_data.driver` is pinned.
-             let result =3D unsafe { pin_init::raw_try_init(driver.as_mut_=
ptr(), data) };
-=20
-             *active =3D result.is_ok();
-=20
-             drop(active);
-=20
-             result.map(|()| {
-                 private_data.dismiss();
-                 0
-             })
+             Ok(0)
          })
      }
 =20
 -    extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
 -        // SAFETY: The serial device bus only ever calls the remove callb=
ack with a valid pointer
 -        // to a `struct serdev_device`.
 -        //
 -        // INVARIANT: `sdev` is valid for the duration of `remove_callbac=
k()`.
 -        let sdev =3D unsafe { &*sdev.cast::<Device<device::CoreInternal<'=
_>>>() };
 -
 -        // SAFETY: `remove_callback` is only ever called after a successf=
ul call to
 -        // `probe_callback`, hence it's guaranteed that `Device::set_drvd=
ata()` has been called
 -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
 -        let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<Priv=
ateData<'_, T>>() };
 -
 -        T::unbind(sdev, private_data.driver_data());
 -
 -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointer to=
 `serdev_device`.
 -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
 -    }
 -
      extern "C" fn receive_buf_callback(
          sdev: *mut bindings::serdev_device,
          buf: *const u8,
          length: usize,
      ) -> usize {
+         // SAFETY: `buf` is guaranteed to be non-null and has the size of=
 `length`.
+         let buf =3D unsafe { core::slice::from_raw_parts(buf, length) };
+=20
          // SAFETY: The serial device bus only ever calls the receive buf =
callback with a valid
          // pointer to a `struct serdev_device`.
          //
@@@ -224,24 -208,8 +189,8 @@@
          // `probe_callback`, hence it's guaranteed that `Device::set_drvd=
ata()` has been called
          // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
          let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<Priv=
ateData<'_, T>>() };
-         let active =3D private_data.active.lock();
 =20
-         if !*active {
-             return length;
-         }
-=20
-         // SAFETY: No one has exclusive access to `private_data.driver`.
-         let data =3D unsafe { &*private_data.driver.get() };
-         // SAFETY:
-         // - `private_data.driver` is pinned.
-         // - `receive_buf_callback` is only ever called after a successfu=
l call to `probe_callback`,
-         //   hence it's guaranteed that `private_data.driver` was initial=
ized.
-         let data_pinned =3D unsafe { Pin::new_unchecked(data.assume_init_=
ref()) };
-=20
-         // SAFETY: `buf` is guaranteed to be non-null and has the size of=
 `length`.
-         let buf =3D unsafe { core::slice::from_raw_parts(buf, length) };
-=20
-         T::receive(sdev, data_pinned, buf)
+         T::receive(sdev, private_data.driver_data(), buf)
      }
  }
 =20
@@@ -292,7 -260,8 +241,8 @@@ macro_rules! module_serdev_device_drive
  ///         Core, //
  ///     },
  ///     of,
- ///     serdev, //
+ ///     serdev,
+ ///     time::Delta, //
  /// };
  ///
  /// struct MyDriver;
@@@ -325,7 -294,7 +275,7 @@@
  ///         _id_info: Option<&'bound Self::IdInfo>,
  ///     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
  ///         sdev.set_baudrate(115200);
- ///         sdev.write_all(b"Hello\n", 0)?;
+ ///         sdev.write_all(b"Hello\n", Delta::from_jiffies(isize::MAX))?;
  ///         Ok(MyDriver)
  ///     }
  /// }
@@@ -341,10 -310,6 +291,10 @@@ pub trait Driver=20
      type IdInfo: 'static;
 =20
      /// The type of the driver's bus device private data.
 +    ///
 +    /// Device teardown should be performed in [`Drop`] or [`PinnedDrop`]=
(pin_init::PinnedDrop)
 +    /// for this type. The `'bound` lifetime allows the data to retain de=
vice resources and a
 +    /// [`Device<device::Bound>`] reference for use during teardown.
      type Data<'bound>: Send + Sync + 'bound;
 =20
      /// The table of OF device ids supported by the driver.
@@@ -362,6 -327,19 +312,6 @@@
          id_info: Option<&'bound Self::IdInfo>,
      ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound;
 =20
 -    /// Serial device bus device driver unbind.
 -    ///
 -    /// Called when a [`Device`] is unbound from its bound [`Driver`]. Im=
plementing this callback
 -    /// is optional.
 -    ///
 -    /// This callback serves as a place for drivers to perform teardown o=
perations that require a
 -    /// `&Device<Core>` or `&Device<Bound>` reference. For instance.
 -    ///
 -    /// Otherwise, release operations for driver resources should be perf=
ormed in `Drop`.
 -    fn unbind<'bound>(sdev: &'bound Device<device::Core<'_>>, this: Pin<&=
Self::Data<'bound>>) {
 -        let _ =3D (sdev, this);
 -    }
 -
      /// Serial device bus device data receive callback.
      ///
      /// Called when data got received from device.
@@@ -400,6 -378,16 +350,16 @@@ impl<Ctx: device::DeviceContext> Device
      }
  }
 =20
+ /// Convert a timeout to the `long` the C side takes.
+ ///
+ /// The C side treats a timeout of 0 as "wait indefinitely", so a timeout=
 of 0 or negative is
+ /// rounded up to one jiffy. `isize::MAX` is `MAX_SCHEDULE_TIMEOUT`, so i=
t is passed through
+ /// unchanged and the C side waits indefinitely.
+ #[inline]
+ fn timeout_jiffies(timeout: Delta<Jiffy>) -> isize {
+     isize::max(timeout.as_jiffies(), 1)
+ }
+=20
  impl Device<device::Bound> {
      /// Set the baudrate in bits per second.
      ///
@@@ -442,28 -430,26 +402,26 @@@
      /// [`Device::wait_until_sent`] to make sure the controller write buf=
fer has actually been
      /// emptied.
      ///
-     /// Use a timeout of 0 to wait indefinitely.
+     /// A `timeout` of 0 or negative is rounded up to one jiffy. Pass
+     /// `Delta::from_jiffies(isize::MAX)` to wait indefinitely.
      ///
      /// Returns the number of bytes written (less than `data.len()` if in=
terrupted).
      /// [`kernel::error::code::ETIMEDOUT`] or [`kernel::error::code::ERES=
TARTSYS`] if interrupted
      /// before any bytes were written. [`kernel::error::code::EINVAL`] if=
 `data.len() > i32::MAX`.
      #[inline]
-     pub fn write_all(&self, data: &[u8], timeout: Jiffies) -> Result<usiz=
e> {
+     pub fn write_all(&self, data: &[u8], timeout: Delta<Jiffy>) -> Result=
<usize> {
          if data.len() > i32::MAX as usize {
              return Err(EINVAL);
          }
 =20
+         let timeout =3D timeout_jiffies(timeout);
+=20
          // SAFETY:
          // - `self.as_raw()` is guaranteed to be a pointer to a valid `se=
rdev_device`.
          // - `data.as_ptr()` is guaranteed to be a valid array pointer wi=
th the size of
          //   `data.len()`.
          let ret =3D unsafe {
-             bindings::serdev_device_write(
-                 self.as_raw(),
-                 data.as_ptr(),
-                 data.len(),
-                 isize::try_from(timeout).unwrap_or_default(),
-             )
+             bindings::serdev_device_write(self.as_raw(), data.as_ptr(), d=
ata.len(), timeout)
          };
          // CAST: negative return values are guaranteed to be between `-MA=
X_ERRNO` and `-1`,
          // which always fit into a `i32`.
@@@ -512,16 -498,14 +470,14 @@@
      /// After this function, the write buffer of the controller should be=
 empty or the timeout
      /// elapsed.
      ///
-     /// Use a timeout of 0 to wait indefinitely.
+     /// A `timeout` of 0 or negative is rounded up to one jiffy. Pass
+     /// `Delta::from_jiffies(isize::MAX)` to wait indefinitely.
      #[inline]
-     pub fn wait_until_sent(&self, timeout: Jiffies) {
+     pub fn wait_until_sent(&self, timeout: Delta<Jiffy>) {
+         let timeout =3D timeout_jiffies(timeout);
+=20
          // SAFETY: `self.as_raw()` is guaranteed to be a pointer to a val=
id `serdev_device`.
-         unsafe {
-             bindings::serdev_device_wait_until_sent(
-                 self.as_raw(),
-                 isize::try_from(timeout).unwrap_or_default(),
-             )
-         };
+         unsafe { bindings::serdev_device_wait_until_sent(self.as_raw(), t=
imeout) };
      }
  }
 =20

--ez8zmCWOhPKNgYRr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscC1IACgkQJNaLcl1U
h9Apnwf/eJR18lKxQHcbPQJokvYPy3rKDwVV5tulHv2BmuE8mBoY1U/sMhoXkqPG
+MkGrpjiuh1S2P9EraAzZFBtS1+uItLuKRccUxc4SEwJqaab0NZ0VhPFL0jlGu3w
yD7wre02Qk9XWAyhTRAXl5EwTgF97UCFEbyeaT3rS4K1adwMqoobgdQ4w5OtCQHq
2QXqNBrG1tt0ht4PVs3/X96jPuphzL9uz2njfWWQ534xHUKpjAAU/D2U3goiTujU
UfEQa5JdtyXms84y5VMgjUok8prtvQ+OKUpMwcWgK8DzFd6RdrYb0GTP5KVO4FmM
peMXaioCQexDjwqYpRVvOa5i6hlrLA==
=3Z4t
-----END PGP SIGNATURE-----

--ez8zmCWOhPKNgYRr--
