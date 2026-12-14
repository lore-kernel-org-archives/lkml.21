Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276799;
	b=lbB/l7fBY77vYyMTOoRoa9ZYnKZO3G0/rT+UEalzh0V7i5+eOMEZ5Xa5Z4MrYJ1WrDrF
	 DESTgjBuS2XKMkS+1X82Jiy5KKw+pN2QB6uOttZJHCEut2p3QuMgzSi2UpdGK37bbwOpg
	 fD/RPTJdEiXhzwEzoKpcjPi6LWu6sl/T5opQI/WPFdO70NhDP393jG/MWpg8sSSxeTMWe
	 7RsjxtQ6KeOcbNnz5Hiub1+UPZPOJAjKp65r8aHn0upTSJHHUTbekYDzAL99ICXvYRrB6
	 qPb9Tph5UT25dp69vF9DrtDYFZ+znTEgbAkUExnXuyU5BLAULUbDGnv4oH8tYdRqj7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
	b=ReCv+FgTuDC2dMT5Ko5BUhxa+enfY9nYAIeyX9CSWjotfgBjgaACpbJVLGZH7u5HcnCI
	 eaiISrxPzXUdkXJt7LwmlSlgjPQQjm2aKVD8akpahR1dxR5w0Gl2QQL4XCDLUexiC/L2V
	 feDz3Llxyhb1sF2aTpdAZJ+Fx1JYNxV+XQGBCLna0HauLOm8kBBia5WvKMyssoSmBzi++
	 2Yi1Sc6P2ziA7vZg5IXLkz4yeh/PFh4D9AG6Z8RRFnlD2p9VqsmwYt5R0O/CCEajZT+GI
	 UQRsafCzxh7z9IES7+h9eZdQnRR5QLQUarRSzMy3O3/g2YYZRu+yTRHBPrf5scw8CfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SlfvYe/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A18F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A18F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlfvYe/X
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4fea434bso377893e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:33:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276797; cv=none;
        d=google.com; s=arc-20260327;
        b=NojCNgbT2Nf1UztSnU58QgHyjRVCJvnjcnrttpOnSCy0KTJzYKoYACddVGxIWysdvh
         QMkTxGytjKZK4j3VdMwUp9dFd2OC693Kba6gzJ5ANXFAytq8jBNHHGsFWnp9drdX1H++
         RkOoZiAFo0Rp0euASWxMkU5OgxgFh0YrcqDmB7Nf/nj/ELpElC9MLMceSFgoktxD4mFL
         X6ihvD43AJocOVD9xsc/0VHMEh963N4eTsEuOC3SoxUI8WmMMRlKA94yv/vZzykh5XXb
         sMa+yY6ATx8b6CFRerpQhCzw/QbCA3YwFxiEtaHmONUoz1M9Gpe/T1cGyUqbiWnCpt0N
         wZ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        fh=5y3GDNQYdEoptxRJdg5BKw6RBCg4uCT5hn33jf75OSc=;
        b=MYCaZPFDIbnYuYleej9i2Og9K4KJq/0ednTNCJHsUdSDDs3m0Yvntbb5uzi3+gVari
         yuc1YQNwku9xWMdARWvW2GS56iS0TibDA/mqTgb4QyfEhsq73f91W199WEtERaY8cI/V
         6jk68heqsMqE2m4JqQqN9PyMvNubJt1FlE35UGiohL2O9Nuy8EWI2ICrZ4ZliO+SCyUy
         z+hEfiwjdWsBvZb9tGiyHZQMpRaBMAFmMVbfqhLWKVYYZCBCEFUcP9zcWt1iO6G9+qK7
         Ewv2g7xTUCpQ+pPvyRtpEptBJqcVr2rs8qnXx7YWC4lggkNqTSo+wM6vQdRsZJXuoN/Z
         NcDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276797; x=1797881597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=SlfvYe/XHhMfdRxWrusU3Z3MxZdfPTlPHR+LMxANZgATngHARsKfeta6LoIUy3WB7D
         rsYq6g1oaiGlP+ce8ARocaah0SFHWMoWNXtaRyH0c1FQ/X2LLp9Eq3yO3AwGIV4abnrc
         37yPCA5dKjCRubszSlM++uV3lL27Ft97ImaPHgYjexLIFMGkpwVgxQTVXcw2Y9t/gaUY
         sD2JTqlTSw5/2/lVWJwzjajo7WvaIZf/YSBPktpks4k83kX5jbFnu11aSmM1jlMNcPBZ
         xBQTgBvDv8Q18n1CPgYK9E7IE1nay1eq8NSN9QQhxdVeN7nm5/6mg5mVCm6hcm7+/b9y
         nWxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276797; x=1797881597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=FDBKZ2krj/eX2nlMWnV1VQKHr9AY8G2VZS9IOL77zVDwOYIqHbOgoAbaRBQ6ozKGgX
         95OB3CQohGIC1pHijdGWbHnXQwx+oEtYoNghwCPZxnNSGso2xTbyr071LAxOqIp90waS
         Xkn0LopZ7Z9uDrZzQ6tCjg4OCWf+fiBAaI2D9Iw3eod5vkiq/vZEcyv4SIjPivDQy7FY
         HRXdAaieAVsOpQA5eom9qXm27UYPC1eTDxonFAbquWT0O+ur/n5HoD666wFdcSfH8DVn
         zQI8raXkQbXTNMUR+uoi2YW2ouU+nS39SozLsQnHeD+pGfaGFYpj5bnHz7/jSPJ0xZQu
         VY/Q==
X-Forwarded-Encrypted: i=1; AL+hErEo4sFI/p5IoFFcmLfQV3SSZnVLWfFgBuEi6371zAWFvEI1+LSMc4KEGoEFKleFztCaBazxf0RIIXeVMkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcvi8L8fb+I8ODSvPCiCnY6oO180ADfodDhxJY1eCKEEYfsd86
	NLZIiX7ye2c2r6lWTCvieigLVV/ZtbJBYwSsBn4nrqYCxUOGTpnF10Uxi+2i7JVoOBN6VwKxBVk
	/pdsbkHplbFBA8M4bC0t4hXZZKz3AOYM=
X-Gm-Gg: AZFdTZeEH0VibcEZGhF5yiUy/6wTZwmEWWsVFLuFarmD08cubWbCLsB4y9h61iyVWJ/
	WCse0TCiResV1ad4jwiYDmws0gVESZMCMlTld9v2l+lwoc9GGJVD+0zDHHxCsKIbqHhw2tPGjzK
	n9ALWbFZC3PQqWN83sHEji5oA4sSSY5FKcxYDIniHQlx7QzzdvDzzQvrje/M08t3gUe+pbKoI5w
	jHVqKaB2A45md5NLGme8KCL86suW1rO/6jhyowMPXP1BQXx7aZdkRKebQhSQ7yXkQPY+oq3bjpE
	exbkfNrOCuMxQOv6nbiWhf4RNXyGJ1mtThJhB2/SVubw+Lus3MPCuW+82ruwun5vEtbuV6JUfdq
	puW52N+KxpbpkC9dT7F5KXKfvSFvnYJ7emMBhuXry9WvG0YyMWWX1JLLsv0vxEo5dOTSAh/70Ko
	yhioprORmGc16LFIeYkSYeBFrs3pMhxLZ55Nb/z21LhMNfotChBVQ/+MnKLxFu2TDRIXN5
X-Received: by 2002:a05:6512:ac1:b0:5c3:a4f0:a70f with SMTP id
 2adb3069b0e04-5c53e8bee14mr6623e87.8.1797276796705; Mon, 14 Dec 2026 11:33:16
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-9-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-9-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:33:04 -0500
X-Gm-Features: Aa3M54oLIwqXpxFXLXud_jHduqYUPtvXPEP3MtsecIvneUd-HHQYn1QE-WCYtKg
Message-ID: <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
Subject: Re: [PATCH v4 8/9] powerpc/cacheinfo: Move to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:45=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> @@ -6,10 +6,11 @@
>   * Copyright (C) 2010 IBM Corporation
>   */
>
> -
>  #define pr_fmt(fmt) "mobility: " fmt
>
> +#include <linux/cacheinfo.h>
>  #include <linux/cpu.h>
> +#include <linux/cpuhplock.h>

<linux/cpu.h> already includes <linux/cpuhplock.h>. The removed blank
line above pr_fmt is unrelated to this patch.

> @@ -367,20 +367,20 @@ void post_mobility_fixup(void)
>        * We don't want CPUs to go online/offline while the device
>        * tree is being updated.
>        */
> -     cpus_read_lock();
>
> +     cpus_read_lock();
>       /*
>        * It's common for the destination firmware to replace cache

This separates the comment from the cpus_read_lock() call it
describes. I think the original layout should stay.
