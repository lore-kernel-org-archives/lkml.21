Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451025;
	b=LhL20ZIkQowl9hb+Z5+n36Q1bv3rGwOtk57rJ24UJZLoTwnQ3utu6Ck7lI3OuYGyopMJ
	 Wpy1oKFuWwLZBHNEoHuwQy8ACtxrzxlb98wqOKyt9a484XD2yu8XCB/7kd8ar4orjKLFV
	 7ZKEkLUWuRNdQI+k4i9mjoQosL1QMh2xbvK9ItCNMmCqmeLe5p8owPgpVV/7s5GNZeiY0
	 AynEFbD2HQfU1y2avgcQU/oHwRco/qTtSt6wgU75zgcE9e9bFm/FKSvmHk/62hHBTI8CL
	 EjIpQJ6DNAVC8BjPyswOhuLlR19UTmPhSfiOYf09uM7DjUsuCVi6sFkYvrvoPLH0XNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:Received;
	bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
	b=EUFqkHD/flHR1WflmAo6RyYX7plOOxZOFnFaQA4NyL2TLKCMHkQwb31D1OCcLauKN7Yj
	 ZNvVerRd3bcL11zcSQHoCpNsVYVd2VJGhxD6+KGf+5zMbmskPCL+dqEvLba3QLzTvINYE
	 ugXgrq+CGnXa3bjaO5uZHIsmlUYnCswczWr0So80tarH/pjwNje0WIbdy6q5eqnjuzmKW
	 oh0r1TB++vSrCnRIolvrOmxpgBKYiDmaLJFIo9WnXxqa8B1olAPWMGqJweSfUTvgjhsx+
	 A2DL5sZIKbApRGPGQOFwhP96xsipm4mVqVo+H759V7lVVbNubjeXds3WrMj0ceQRzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPjqCGKn;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B75606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPjqCGKn
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso971254a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796451024; x=1797055824; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
        b=WPjqCGKnCVR7TQxJJyqLxZ6ONpV/HMH3yBLEIa+IGuPI9GcAHuIRE0KUA2rqMR8GFb
         xerzG75gsa6BnCpFTjV5tC6eQ21Z1JCYGxTHDOC873pDM0fHRAiHtZDUhABFhz1cOLk3
         EiiOxtSgoqKtO8HfdK9R4IWJjUyvNBPsg36esj+sVhSZwUllA0Ssh/eJKg5/X1ocBf53
         Y8nKMCeq2oig0edUm6SiklVThz3nDSp3YHDfSWaRybBBwzgKk0FYMwU8P1BWbWUR9fDF
         BnFU5sa172qtx/VIJVdCKygjQH2DYp1W11bjCKclrGnGKaSx5RdiND1XEhXF31wdE/+Z
         pPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451024; x=1797055824;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
        b=zN/rc7FRlAT+CXovElgzLjIOh/MRuOcyHnLxCgmo6USI7gYSA0TZIfbzbCW/dNs8wI
         860edzbezjndLWn8qh3sS/61xQgVloRME9skkmFqNwVsjDAQeOoKMZQ1f/E1WE/FICLx
         mhfeoUWnlZfDRqdF1ueo0ab3+il0okGZZ0vasHHLzKVoDYcd4RPplcr672gEJdq/f5e7
         BUBTENw+s1aWKF40jd86tvH/nos+H5jgKXdW/C7b5RWLIX6mau5t9jByQFdTqRZN8yOG
         ySpeqYY/vTJmtcFclKYyGdqVGHNZD2WNI4mtF/fZmoYLPrNjdb3nSZj9y20z7/lpZ+fW
         c7uQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Kt/m2b76usmO1N12LSkYhM1Yp3ITI/nQQtn31hlX+gwfZGA6V4EhKt2Pjyt1CdB8F6JzqZgA1rvI+jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bMOr5d09Pq5OObwuK38V3l1/mS3idXM67DjWwNhCeIZzWr5g
	RJ3wDfdUmySMhTZ0fyGFdDKQYyR6zpVN+dMX6gbthFByGNljQfZcQND8S+HQz7+f+w==
X-Gm-Gg: AZFdTZdC7WCSTTOWUQ4gty1JZzer8sX/s+cq1Mk1oltc5i6huhLx2qvaiABS+b5UFvw
	nMa5ha5OCeSjJj9toODJrLvJfV+su2nm9PDFVi2kNlkpdYXN6cWaCt6wTCu0OaHEgE10MoYEG8e
	5WVQDyy9uC4brZeccFcFZ5H5m5Wn+zkJSUb7B7yOrCej23PbXpVoBHB9+qjC/ow7nycnHwVZO96
	0ExdlHvvThpTFAkLm/FgEnR9DY0zCfKGj1Xqj87jEOLlNmPq88sMeAMVgRUyPWGVzy5SP2JW80U
	xUSJ/vyR54mukAe51rYwhaUIS38isjFb6wx6s8hU2vGwhp5hjSzRLEkQZomBPZAbAhIjtnklzY9
	RI2lQAyMnBKNtInx7lIRJiIG7JeK+FlEFmyyXfdDHRP3rx8qFWd7uSQCPzCQOD5l0NyXlUhCaGs
	C3naH7V4o9MLC8i6hO7Q+FnbQroXnO0i3VTx/DhqU8ycbp8FXyfTwvPB8wxVBGIi3o7bzbCc/+p
	kkDHTBXlyOCDnBALZW9N5chsKnx6rnuZIIMzZrrrCYhbwL45b5uc3a2Wb6rzGm9lejjFtlHhBkY
	v0PkxTBK5PM1xSFTBGvYtwkHMDI0JsiKWc94Spz/4m0efUX8i+LQ+8UOXIIcO04UKd+cHxptvZa
	63voWROMuvOqOGAALmXWKbotHLEz1FMBSKSVDQliLxXniUq2L+7pTnmZIahcDaxvZvs42oHdHc+
	yY+Mu51DFP3SI=
X-Received: by 2002:a17:90b:3147:b0:3b0:91ce:6726 with SMTP id 98e67ed59e1d1-3b5e0692ad9mr3675824a91.21.1796451023593;
        Fri, 04 Dec 2026 22:10:23 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm1278491a91.1.2026.12.04.22.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:10:22 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 4 Dec 2026 22:10:18 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Prashant Malani <pmalani@chromium.org>, shivakumarmar@google.com,
	bleung@kernel.org
Subject: Re: [PATCH v1 1/1] platform/chrome: cros_ec_typec: Re-register cable
 on late SOP' discovery
Message-ID: <CANLzEksA8_40XbxoaMOk4_bbde6PjHXp+GrYut3gEC2fKxniYQ@mail.gmail.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="b8K5uieUI/wBKrBL"
Content-Disposition: inline
In-Reply-To: <20261204093848.3212079-1-shivakumarmar@chromium.org>
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 22:07:58 -0800

--b8K5uieUI/wBKrBL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva,

Thanks for sending this upstream!

On Fri, Dec 04, 2026 at 09:38:48AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
>
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.

The overall approach makes sense and works well in my real world testing.
It would be helpful to briefly mention the user-visible impact and hardware
where this was observed (e.g., Brya/Redrix with an e-marked cable and a
Thunderbolt 4 dock, where blank cable identity prevents USB4 mode entry),
and note that re-registration is needed instead of
"typec_cable_set_identity()" so active, pd_revision, plug_type, and plug
altmodes are all updated cleanly.

> Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
> to re-evaluate SOP' discovery when a placeholder cable with zero
> id_header is present:
> 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>    registered cable still has a zero id_header.
> 2. Keep the existing placeholder cable if valid identity VDOs are still
>    unavailable on a subsequent check.
> 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
>    (along with its plug and altmodes) via cros_typec_remove_cable()
>    before parsing the new identity and re-registering the cable cleanly.
>
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Please include a "Fixes:" tag referencing the commit that introduced
cable registration, and CC stable since this affects stable LTS kernels.
Instructions on how to format a "Fixes:" tag are here:
https://docs.kernel.org/process/submitting-patches.html#describe-your-chang=
es

Yours should look like this:
Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
Cc: stable@vger.kernel.org

Also, it looks like this patch was generated against an older kernel
tree (probably the chromiumos kernel branch chromeos-6.6, given that's where
the Brya/Redrix board is on ChromeOS).
You missed some current maintainers. Please rebase onto
chrome-platform/for-next (or linux-next) and re-run
'scripts/get_maintainer.pl' on the patch file for v2, which gives:

Benson Leung <bleung@chromium.org> (maintainer:CHROMEOS EC USB TYPE-C DRIVE=
R)
Abhishek Pandit-Subedi <abhishekpandit@chromium.org> (maintainer:CHROMEOS E=
C USB TYPE-C DRIVER)
Jameson Thies <jthies@google.com> (maintainer:CHROMEOS EC USB TYPE-C DRIVER)
Andrei Kuchynski <akuchynski@chromium.org> (maintainer:CHROMEOS EC USB TYPE=
-C DRIVER)
Tzung-Bi Shih <tzungbi@kernel.org> (maintainer:CHROME HARDWARE PLATFORM SUP=
PORT)
Guenter Roeck <groeck@chromium.org> (reviewer:CHROMEOS EC SUBDRIVERS)
chrome-platform@lists.linux.dev (open list:CHROMEOS EC USB TYPE-C DRIVER)
linux-kernel@vger.kernel.org (open list)

For a single patch, "git format-patch -v2 -1" will also generate
"[PATCH v2]" without "1/1".

> ---
>  drivers/platform/chrome/cros_ec_typec.c | 20 +++++++++++++++++++-
>  1 file changed, 19 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/c=
hrome/cros_ec_typec.c
> index c7781aea0b88b..8cfce61965674 100644
> --- a/drivers/platform/chrome/cros_ec_typec.c
> +++ b/drivers/platform/chrome/cros_ec_typec.c
> @@ -859,6 +859,22 @@ static int cros_typec_handle_sop_prime_disc(struct c=
ros_typec_data *typec, int p
>  		goto sop_prime_disc_exit;
>  	}

Watch out for the error path right above this hunk:

	ret =3D cros_ec_cmd(typec->ec, 0, EC_CMD_TYPEC_DISCOVERY, &req, sizeof(req=
),
			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
	if (ret < 0) {
		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", p=
ort_num);
		goto sop_prime_disc_exit;
	}

Previously, "port->cable" was always NULL on entry to this function, so
jumping to "sop_prime_disc_exit" (which calls "cros_typec_remove_cable()")
was a no-op. Now that "cros_typec_handle_sop_prime_disc()" can be called
when a placeholder "port->cable" already exists, a transient
"EC_CMD_TYPEC_DISCOVERY" error will tear down the existing placeholder
cable.

Please return "ret" directly there instead of jumping to
"sop_prime_disc_exit", so the placeholder cable stays intact and the
"PD_STATUS_EVENT_SOP_PRIME_DISC_DONE" event remains uncleared for retry.

> +	/*
> +	 * If a placeholder cable was registered earlier with zero identity
> +	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
> +	 * valid VDOs are still unavailable; otherwise tear it down before
> +	 * parsing the new identity so it can be re-registered cleanly.
> +	 */
> +	if (port->cable) {
> +		if (disc->identity_count =3D=3D 0 || disc->discovery_vdo[0] =3D=3D 0)
> +			return 0;
> +
> +		dev_dbg(typec->dev,
> +			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
> +			port_num, disc->discovery_vdo[0]);
> +		cros_typec_remove_cable(typec, port_num);
> +	}
> +
>  	/* Parse the PD identity data, even if only 0s were returned. */
>  	cros_typec_parse_pd_identity(&port->c_identity, disc);
> =20
> @@ -1064,7 +1080,9 @@ static void cros_typec_handle_status(struct cros_ty=
pec_data *typec, int port_num
>  	}
> =20
>  	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
> -	    !typec->ports[port_num]->sop_prime_disc_done) {
> +	    (!typec->ports[port_num]->sop_prime_disc_done ||
> +	     (typec->ports[port_num]->cable &&
> +	      typec->ports[port_num]->c_identity.id_header =3D=3D 0))) {

Thanks,
Benson

--b8K5uieUI/wBKrBL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxOqygAKCRBzbaomhzOw
wofQAP4oGbDCSk7zjeQslvHJxPQ8Pylt7a3i6T7IzkdqJOu/OQD9F5asGSl67a6e
xWu9w6xTpXOEL8O5+U85bxANZF1CXw4=
=gAVH
-----END PGP SIGNATURE-----

--b8K5uieUI/wBKrBL--
