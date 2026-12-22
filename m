Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960978;
	b=MbtqTM3AO6MnfPd9lblGs9pROys3/SmximqymknpyDFr5HqiXar0XKuPUSajRnHWtRXB
	 sUCug29A1bZprpnBc6hTk3Z7eA/HOddYMt/74P2P9E4Wi3WiKZAQKFoMOod9L5/UOpvcY
	 zEAX/G+c5eiXHz2jex8svKxSBfTWUCmw6Y0Ut32fhzqC9IE+dErW6rzAT42LnhFGhQ1Dc
	 8BrCzCSCnI+tQZKINFg/utVdFYJgftvmFfTZlWUPXyRfh1B1rbgVZQUxFnqAuUuUGOy4I
	 hhIs8xp4fbU0LRb2SmDdtz64/zRxzSiWz94/k15zJFlj0KPN5z7Rm/2RF5NqBhuL71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n3RHDFPhy27OVSnLbyf74n0s9Rj+DfmBgR3VtfYM2CE=;
	b=sIiMu2QMG224DMD3CoF3U5S214fP+YZCJIH+tuN+tpAWwwjlK0g6Qx5lcAeDOroZk6yF
	 KYOQ5XqDZkTJ5VvB3/3GUDjGx97o1PT6IZNHS0mwF1VrMDVEMC/JHtut09SR8GDd7S/sG
	 mLPtoP+8N3fc8qYy+dBm4fBMSPsO7/gzpdNU6n8BauUZBZkTnygMi+PYi7J63aIem9KwI
	 igXsHfS4ii9E/VlI5G/sQbXH6Pu1/e4qQgZYD52yY3v5sTHz7E1sNcYWPkAmjdoIpJFti
	 Z6WN6YRNIoKz7sFAwSqmEScRTRWvmmndAwRvuzj55X8KZKZ4TZCSGB7XXbomTIcTVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrcdoT+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E4C606A31A;
	Tue, 22 Dec 2026 17:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrcdoT+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CBE1F000D9;
	Tue, 22 Dec 2026 17:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960978;
	bh=n3RHDFPhy27OVSnLbyf74n0s9Rj+DfmBgR3VtfYM2CE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HrcdoT+3uYKQLJHFfqxi52YDXsNXv8kOuyzUoyGd8EYuLz5lCuoALALtSxmhul47u
	 GmVgQ79rsI7zSgjIcV/31y1Uq/Hb53RimRDx636kMfXe6RJQqf1Fs7PUERqErqeNlk
	 /8Y90EjTIA+GEZ689UhebpZG1p1e1Bpesw5qyhV1TCAGNDDW8Jaocd1bi77LnNmOLf
	 nPhJufF9ueDitZcAFB5p+wRctx/Ko4GrSCV4lAQn1zJsScQrOFSUurn7fwDWCQ0zdI
	 r8IVRcBjKqXstLNz5Pc5Dk6VqAts5ZKXsRg1qSfmqYL4nxUGCqekgiy1rgRcoruURn
	 qOiPKRAFn5A3A==
Date: Tue, 22 Dec 2026 10:36:14 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Greg KH <greg@kroah.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: Re: linux-next: manual merge of the tty tree with the driver-core
 tree
Message-ID: <20261222173614.GA3797562@ax162>
References: <axwLU9vcC7BlIzTi@sirena.org.uk>
 <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org>

On Sun, Dec 20, 2026 at 05:43:55PM +0100, Danilo Krummrich wrote:
> This resolution seems incorrect, please see below.
> 
> [...]
> 
> > diff --combined rust/kernel/serdev.rs
> > index fd998b68b74f3,0cd10dedd171a..0000000000000
> > --- a/rust/kernel/serdev.rs
> > +++ b/rust/kernel/serdev.rs
> > @@@ -81,6 -76,7 +76,6 @@@ unsafe impl<T: Driver> driver::Registra
> >           unsafe {
> >               (*sdrv.get()).driver.name = name.as_char_ptr();
> >               (*sdrv.get()).probe = Some(Self::probe_callback);
> >  -            (*sdrv.get()).remove = Some(Self::remove_callback);
> >               (*sdrv.get()).driver.of_match_table = of_table;
> >               (*sdrv.get()).driver.acpi_match_table = acpi_table;
> >           }
...
> I think the correct resolution is to retain Self::remove_callback, so the
> resolution I came up with is:
> 
> diff --cc rust/kernel/serdev.rs
> index fd998b68b74f,0cd10dedd171..c60a2e9d4738
> --- a/rust/kernel/serdev.rs
> +++ b/rust/kernel/serdev.rs
> @@@ -209,6 -172,24 +172,11 @@@ impl<T: Driver> Adapter<T>
>           })
>       }
> 
> +     extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
>  -        // SAFETY: The serial device bus only ever calls the remove callback with a valid pointer
>  -        // to a `struct serdev_device`.
>  -        //
>  -        // INVARIANT: `sdev` is valid for the duration of `remove_callback()`.
>  -        let sdev = unsafe { &*sdev.cast::<Device<device::CoreInternal<'_>>>() };
>  -
>  -        // SAFETY: `remove_callback` is only ever called after a successful call to
>  -        // `probe_callback`, hence it's guaranteed that `Device::set_drvdata()` has been called
>  -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
>  -        let private_data = unsafe { sdev.as_ref().drvdata_borrow::<PrivateData<'_, T>>() };
>  -
>  -        T::unbind(sdev, private_data.driver_data());
>  -
>  -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointer to `serdev_device`.
>  -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
> ++        // SAFETY: `sdev` is guaranteed to be a valid pointer to `serdev_device`.
> ++        unsafe { bindings::serdev_device_pause_rx(sdev) };
> +     }
> +
>       extern "C" fn receive_buf_callback(
>           sdev: *mut bindings::serdev_device,
>           buf: *const u8,

This resolution requires undoing the removal of .remove in the first quoted
hunk above, right? I see the following/warning error in next-20261221:

  error: associated function `remove_callback` is never used
     --> rust/kernel/serdev.rs:174:19
      |
  126 | impl<T: Driver> Adapter<T> {
      | -------------------------- associated function in this implementation
  ...
  174 |     extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
      |                   ^^^^^^^^^^^^^^^
      |
      = note: `-D dead-code` implied by `-D warnings`
      = help: to override `-D warnings` add `#[expect(dead_code)]` or `#[allow(dead_code)]`

  error: aborting due to 1 previous error

  make[4]: *** [rust/Makefile:839: rust/kernel.o] Error 1

Applying this resolves it for me.

diff --git a/rust/kernel/serdev.rs b/rust/kernel/serdev.rs
index 74a7fbbd4968..c60a2e9d4738 100644
--- a/rust/kernel/serdev.rs
+++ b/rust/kernel/serdev.rs
@@ -76,6 +76,7 @@ unsafe fn register(
         unsafe {
             (*sdrv.get()).driver.name = name.as_char_ptr();
             (*sdrv.get()).probe = Some(Self::probe_callback);
+            (*sdrv.get()).remove = Some(Self::remove_callback);
             (*sdrv.get()).driver.of_match_table = of_table;
             (*sdrv.get()).driver.acpi_match_table = acpi_table;
         }
-- 
Cheers,
Nathan
