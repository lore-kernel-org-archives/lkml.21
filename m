Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785038;
	b=TYDfWsfCAB1R+leYYykjL3HgOWK8PMXDrpnJ0hlxon8f8KKRPXJQy2pG1JoAYAQfaU5Q
	 F7cOAXyBwq3+ej9NzJlRndh7SF8EdOdcxI9T+nSNICGkfwfeh5Yex2G1z45f4F37dwzfA
	 NYDSkfPC/Kx9wQ8CJ+o3lU6uYReMSqGv83kOLqdE7ihVslRMWeLElk8bUQUiGogtKCmpF
	 ZHvWboAjjCc3Rd+hqdfgnfbb/ZhYxe5YmFL2uA/mzYZvLHbrto6MHZwKcxxmoltKjV8y4
	 il5wXboQ0BeGoJibu4QoGV23OhFePTJVQEoOjQzlb3RbwKEmoKwc6hadVg1y6uYSt5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785038;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=+FZE+XqxEl1ZgGwJKsJb/6Wy47aAsVJY7hbElSx35GA=;
	b=RvSTQu5Ymw8Xg1sxi+R9TUeJeUIo+4WxkZzanghI30+x4bOLqgiloBYJKAlJtmBucJ6W
	 pBa7vVGw8QEG25ubt7Gvazz+uR3ygW5QZhkVMqXu6IJSr1CUiVgCl+d7o8gZUD7SdOUz9
	 rqIYgoKUGlbe8zbmjfDPpZlUelM6uXo8SDgPNCyRvC/bQ69iQ5q+z+dDEKCtlDHIkAQLx
	 lawFg7t65gBfj5Y4i1gYKUp9la5UW+7Kjj3/NUDy4mwHB5AHgZFNK5axPPjKDGyTNmtw1
	 YVAMD1zPo5bM9V1yx5OYUoLBP0pIFIvfsyRVTX7K8Ru/isYlXQPgQN0tRAqAhyNcwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuiEmVxC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98917606A31A;
	Sun, 20 Dec 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuiEmVxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1281F000D9;
	Sun, 20 Dec 2026 16:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785038;
	bh=+FZE+XqxEl1ZgGwJKsJb/6Wy47aAsVJY7hbElSx35GA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=VuiEmVxCb5gWEsdoaC2O3/6cM9LPC6p7rV+O/GC6+Bu3/++OQFaDpYUP/tswbaBZf
	 bAvRGjmHlLryv8Y1ppz8lrNQtBZy62h96tJ8r8UMNF/G99/hsJG/GeINvE3AUBjj0Q
	 qHXnqAtW3vHAbG5Iz/2XN6vEkD1b6LcOJJ+wrJffMj9wnE+Kf0BcR8RmTiCMBLlHQ+
	 wpU782eKZU8DUTMuXRG6+i0j2c2nHhJ9jA6m0hAOw9CYGRx+z1PCwcqyJViz5TKAds
	 jNP8WOJWDW0Fat3GgGPR+pd+iQxOE3w6L+1yhi0r0fKGoNVw13CFrrTsgsAiEEWtDj
	 3uz3RVe7FQtZg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 17:43:55 +0100
Message-Id: <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org>
Subject: Re: linux-next: manual merge of the tty tree with the driver-core
 tree
Cc: "Greg KH" <greg@kroah.com>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Markus Probst" <markus.probst@posteo.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <axwLU9vcC7BlIzTi@sirena.org.uk>
In-Reply-To: <axwLU9vcC7BlIzTi@sirena.org.uk>

On Fri Dec 11, 2026 at 3:40 PM CET, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the tty tree got a conflict in:
>
>   rust/kernel/serdev.rs
>
> between commit:
>
>   f8b96c650fa2e ("rust: serdev: remove the unbind() callback")
>
> from the driver-core tree and commit:
>
>   055cd1f3e1b7d ("rust: serdev: Simplify callbacks")
>
> from the tty tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

This resolution seems incorrect, please see below.

[...]

> diff --combined rust/kernel/serdev.rs
> index fd998b68b74f3,0cd10dedd171a..0000000000000
> --- a/rust/kernel/serdev.rs
> +++ b/rust/kernel/serdev.rs
> @@@ -81,6 -76,7 +76,6 @@@ unsafe impl<T: Driver> driver::Registra
>           unsafe {
>               (*sdrv.get()).driver.name =3D name.as_char_ptr();
>               (*sdrv.get()).probe =3D Some(Self::probe_callback);
>  -            (*sdrv.get()).remove =3D Some(Self::remove_callback);
>               (*sdrv.get()).driver.of_match_table =3D of_table;
>               (*sdrv.get()).driver.acpi_match_table =3D acpi_table;
>           }

[...]

>  -    extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
>  -        // SAFETY: The serial device bus only ever calls the remove cal=
lback with a valid pointer
>  -        // to a `struct serdev_device`.
>  -        //
>  -        // INVARIANT: `sdev` is valid for the duration of `remove_callb=
ack()`.
>  -        let sdev =3D unsafe { &*sdev.cast::<Device<device::CoreInternal=
<'_>>>() };
>  -
>  -        // SAFETY: `remove_callback` is only ever called after a succes=
sful call to
>  -        // `probe_callback`, hence it's guaranteed that `Device::set_dr=
vdata()` has been called
>  -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
>  -        let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<Pr=
ivateData<'_, T>>() };
>  -
>  -        T::unbind(sdev, private_data.driver_data());
>  -
>  -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointer =
to `serdev_device`.
>  -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
>  -    }

I think the correct resolution is to retain Self::remove_callback, so the
resolution I came up with is:

diff --cc rust/kernel/serdev.rs
index fd998b68b74f,0cd10dedd171..c60a2e9d4738
--- a/rust/kernel/serdev.rs
+++ b/rust/kernel/serdev.rs
@@@ -209,6 -172,24 +172,11 @@@ impl<T: Driver> Adapter<T>
          })
      }

+     extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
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
++        // SAFETY: `sdev` is guaranteed to be a valid pointer to `serdev_=
device`.
++        unsafe { bindings::serdev_device_pause_rx(sdev) };
+     }
+
      extern "C" fn receive_buf_callback(
          sdev: *mut bindings::serdev_device,
          buf: *const u8,
