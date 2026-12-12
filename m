Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069088;
	b=q5iYTAAvm+msr54E8gX/toEKzexW/2qHxlnDTLfKGjMhcOGKe1Allc4atAhm0GD0QsL4
	 kE8NFE+sAO6ydNU54C9rFdExLjmitaAKAbLv64tQhe9pk/fEomYGP+5cVMwVmHarXtG6W
	 OQtXxn8WayErKGn4WJ/YNJX+Os94Iie2odsDkhtQU/y67pnQlW3WP+3Qr0CxCZ1wybPLH
	 StRQPsEa3+CsOTMj6/d/Mfy9Ie8OL7N33AEdzHtw54iFKO6mTD9phfjvxbaZQ2WWdA8R3
	 ycq7TPKRCq37RJluL2kZFSqXnDzZvvpny4imgiX8T00tclOFKDbyk6EQeu3jDkvHyQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
	b=Rx49cgUsrdWWKyi2I2ix0aoeiTcqoYoY1Wqg5qw9oEr/rM80IYjnRuP6Bdg8MuDWhz8B
	 DpVnI0wKpUpUt5UmR220/cB9OicAEwUkJB2X7dQITpfxxZSzrt5oVjyhjse5XyFsku1eT
	 rR0dTjkbrvjY8qgLcyLg2pX/ZB7l4vNI8yZpWTDHPw4nsRRy/X94ksEdiVlbc4njHH5Sf
	 J+7mlCBzvQCp3mxwHHEU9JNNJGOs9ksOIYXzSF8a3183Z6h6eQVcSsSo6LXhEs53b4CuL
	 lnD78ZOFxjfhoPizFuPcwTYrx/63owHFoOwa9qRuU6Sf60qIvAe3jONcDxM3bv58Pnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C157A606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C157A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=p3RTVPXv
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67583c777abso1662238d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797069087; cv=none;
        d=google.com; s=arc-20260327;
        b=qesPJX/omk11gc6v5ALmA9V0X5ArD4aYaBZ8JMQx0EIVuTep4eiX6bd0mXFfeyyRgT
         cF5LcW37d5tpNmTpL0SwK+lod5F1w80U79GhvqQMr9au0cZHmyLOl2cVq89CEoENbPCu
         4F5+J7D9Opy+OnEFhUx2nd0GcJFJ8R3wJHGHUEyPwcyJrQjzYZ32WCRVV2UG2waG1EBE
         Rn7emYQlNGjDK6Sbz4BhbsYJGbpHy/DF0K4693QpzC7LuWN6ajlBA/ZtwW9WzWotTVqK
         Y0c/g8srvjXzNsO8YIryipw53TapNGT9zIwqgwoQoHepUuHWAUHy9oLS9ZvXXHZ5Wws4
         9VYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        fh=9sZn0YoXnY+8UDrI/KJOwUerE23HRE6CK4BN5b5zHzE=;
        b=m2QgZPT3eLqoMCoJp1AIwSOSup5LUvw2UMFxAinKlAv3V1pu2bpMZBXohwomZP/Ykb
         kTmi3FV/Unrgi3v60PROCNdBQBiqErShUasRj9UJfD31KGBijntJGSeBej1wDATIyHH7
         iDVnX4mOxChP5pwt4MbkU0lb4JTIy1+zWvTz0xG1BQKQU6VW7bbl7tUYYfECyx7ePkog
         ciWNiktIGjiHd8iP/FVdApdMi2bgUfNzTSa8MWAvRs5F2pLXIMNpwv4Bgp4NWiMUCgxR
         US1QuKKvRUKWAjc99vLyxKb1QzSXTWFeAaND1lqv77qc5opnq6ok3gm7vUp8lB8lBdBV
         rjhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797069087; x=1797673887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=p3RTVPXvyXn/4j7alxh4PsNUAFOQTXhPlw3LWpUrN0ZrlGK5wyqWMNJcF3hYwFITQC
         5z81V3vrSnQrx/209k0L57LldaHjfVyke5dIRjgAQnaxW7dTyXyA8dk1Y2J2DrytBB77
         BSDv4X4wyDus9rzvE1ED+4PNsba+BmODWpGvqm+orohcWfQEYHXO/nDiBIxsk4+novwg
         SL0IMmE4r/QskwDaeyOonkfFef5SbvJuU+7Otd2zHoH6kn+OhZxz2Kv/iyux10EjRih4
         W7rhCD7QBGvK+hApYAMkHTwARWfDhnz1U/dgo40yuw/uF4PHKyCAlvtcXoSrIWkK6AXi
         EGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069087; x=1797673887;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMHyfautdQPOr68zhAczx9l/UfO+KoTmLK3Y5Z3Qh+I=;
        b=mCPlhznYF5E2Po9C8sCv4NpkdZqeHp8lCHFHZsoMPcF7XM6od28HMcDMpeECvkfXK3
         S8gDvQ0wHdWV/DzbwxsFE6dMv8QebEO5PBHiMVv9ZwhGmZusF3dNfQT+LxlYD3Ou7o9A
         +Y10Wo5gqE5bPKiDueHbUjbThDN7e+BYPkLAV28rQYtVeyfKDgZUIpfWBah1SbKQ9Ea7
         uCSa8kIlzeSSzuBNDdd6qIHFzpWKpzrnWwwnuDQGn7cRaJv15Iqs5eQoRCY4t7bDudEb
         tp1oiY14kN+Tlc0I98NDvzw9fqiion65v3fM5KEsXuDji4ynt4YJKBx54HcTS6kR85U3
         WEyA==
X-Forwarded-Encrypted: i=1; AL+hErGueRiYb20D/ldUpOYkrqPbQ1emYDRTAnQpuLeeFz6y/PcPUKb2s7dUdLDkdnpB5h2Y8tx1A/vRBjBW4yY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo5Pmu48XMbh8ERlyFFhzEBwnFavfXAcwZc4Y2dHqGMBfxQ65V
	myq818N2tXuiXnxIenvYYXcb+uojdtK3eMWaDcGwWlIkc1gjuN02LxB0yFeY5pO3jV2WGcn4UNl
	3khe2JGfQ2cD0f+GJGrAsou9nm8oFvKq3nq4O7Go7QlY=
X-Gm-Gg: AZFdTZcMFnkJkdVSPikQgTK64Xm8eER1SOBkLdveDcZIiH1/mw5zjFgrxM2FNcWUGKD
	jlZfKYn8B3lx6baZam4SRfa3pXDw1V4jnT/+ybEK+Zb8xBnaNfrgMl5E6Z6gz6AAka6jf6ZtqTv
	t3qfuSSo2jnThFJQnY6drH793ydbFV5DSLh9eiS9zz9k3Mr35OUTzOe3ZyWFehW0r9l0SlmwUPu
	u+xC2BBtWHprbR7elGdk3ljf3VvwOMsoTgG9C0q+uSg8e1FJVK3NJKOFMvSG5TrJIkxid+/nfLP
	pftQznRZBRw/eSDetAykd167dds/HPVMfRg/trn+HLo+85jbJ8GJrmS1+9pzRWNbCqOZ8f7tS4r
	1pNHHKn+qz+5KyDSF2T8lX77cLR1hchimK2lTi1S+eo2Y7fdfEqJ+Blp9cex9P/x1SEIYXUATu9
	l0VOqRnMW5/WsmPL3A1mKu5lo8xDV8Pw6RIQgrDQ==
X-Received: by 2002:a05:690e:1c1f:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-6805eaab753mr698957d50.1.1797069086680; Sat, 12 Dec 2026
 01:51:26 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 04:51:26 -0500
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:51:26 -0500
X-Gm-Features: Aa3M54pKtOGZTXCQEYVH8oUrQPM1sGJ1rzkeZr3pByhRTTLIIu0LoeGHFwXyRiM
Message-ID: <CADaX-_Z6G+kN27BXVMye82vaXn3RmrXe4KPt5jjnATa4ZtvPvA@mail.gmail.com>
Subject: [PATCH] ima: do not trust the digest size returned by pkcs7_get_digest()
To: zohar@linux.ibm.com, roberto.sassu@huawei.com, dmitry.kasatkin@gmail.com
Cc: dhowells@redhat.com, lukas@wunner.de, ignat@linux.win, ampr.mhd@gmail.com, 
	eric.snowberg@oracle.com, bmeneg@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() ignores the return value of pkcs7_get_digest() and
stores whatever size it reports.  For an ML-DSA signer with signed
attributes pkcs7_get_digest() returns the whole attribute set, whose
length comes from the file, and ima_eventdigest_init_common() then
copies it into a fixed 201-byte stack buffer when the template has the
'd-modsig' field.  The measurement is taken before the signature is
appraised, so no valid signature is needed.

Accept the digest only when the call succeeded and its size matches the
reported hash algorithm; otherwise leave the modsig without a digest,
as already happens when pkcs7_get_digest() fails.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself")
Cc: stable@vger.kernel.org # v7.0+
Assisted-by: LLM
Signed-off-by: Gy=C3=B6rgy Bolyki <bolyki@bolyki.eu>
---
This bounds the digest IMA accepts from pkcs7_get_digest(), so the stack
overflow in ima_eventdigest_init_common() is closed on the IMA side
whatever pkcs7_get_digest() returns. It is meant to sit alongside the
messageDigest fix David is preparing for pkcs7, not replace it. Tested
under UML with KASAN on mainline 0fbf78feb38a: the reproducer from my
earlier report gives a stack-out-of-bounds in
ima_eventdigest_init_common() without it and nothing with this patch
alone applied.

Also, my reply of 10 Dec on this thread went out as HTML and was
rejected by the lists; it only reached Muhammad and David.

diff --git a/security/integrity/ima/ima_modsig.c
b/security/integrity/ima/ima_modsig.c
index 632c746fd..d8d8c1254 100644
--- a/security/integrity/ima/ima_modsig.c
+++ b/security/integrity/ima/ima_modsig.c
@@ -114,6 +114,19 @@ void ima_collect_modsig(struct modsig *modsig,
const void *buf, loff_t size)
 	/* Ask the PKCS7 code to calculate the file hash. */
 	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 			      &modsig->digest_size, &modsig->hash_algo);
+
+	/*
+	 * The 'd-modsig' template field and the blacklist check expect a real
+	 * digest.  Do not trust the size reported by the PKCS#7 code: drop
+	 * anything that is not exactly one digest of the reported algorithm.
+	 */
+	if (rc || modsig->hash_algo >=3D HASH_ALGO__LAST ||
+	    modsig->digest_size !=3D hash_digest_size[modsig->hash_algo]) {
+		pr_notice_once("modsig digest unavailable or malformed\n");
+		modsig->digest =3D NULL;
+		modsig->digest_size =3D 0;
+		modsig->hash_algo =3D HASH_ALGO__LAST;
+	}
 }

 int ima_modsig_verify(struct key *keyring, const struct modsig *modsig)
