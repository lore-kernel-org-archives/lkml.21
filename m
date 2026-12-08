Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703287;
	b=MbG1Sb/aV0/cuOlHsfbYmb/uwJROtcX+WyJUH2au8nJiELDfVjhlP6dJJUh5eG6qt2UH
	 sVAZlUA5xU7O2ManDc8sgVt3KVRruijOgkTsErVDYFs7+7o2G7Jp5cnSLRXSZMlQWqPnF
	 sGepmUL8R0GDYcoikqfEEovXKArMhTX6mlyTnsZNNWo0q/45NkDNfn1GkwOg8qRDtvc6a
	 vOXBlEj/cMMH+7/UUAlKugej4VMH1VGODk8yRMxTp5PX4+Urs/rcCsFlvmkbhoKp88K93
	 qhQfEYESk6LtlACgqJWpKo9tqWfIOZyplgJLMM9w8XOF4rx6nbWs8l46D/Opv6DXXEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=cpFkh5cmyyz6q02Li7ueOfb6GhM89KPR8t2LpQ4t+NOF/izI8a42i0LubE1E/bSRTc9P
	 xK2bm8bpYDJQHmeIo++XBFbPxNsPI1d1ZU7Rczc7huaf5fiEOmsLIbsX1w8E9/Nmg1hVH
	 KMwixzDWRhRRIL28On9gCA30azA8cbr1mCK+WVI9sNv5PVcqxG3cUOs9120Koa4dDPzKp
	 7q2at9KAhz2i7JgI9u4dovRI9DZ6JTs7ZpPI4kvNEqxtAmt6v0S1sRtbVSTmjof+HxXyW
	 vmE4T0yauX6oQCCfef/mUlTzojdpylo5VaIyCZofg8eGKJghHXyd6156Q+di/wSbJKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCoiZNQ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3017B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3017B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCoiZNQ3
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so4523052a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703285; cv=none;
        d=google.com; s=arc-20260327;
        b=K0A5oSHdx7P3CXSYRW3OoxdyneUUhddeblYoIaYaJTJX7/loeZuMQXmLQQVJLFylu4
         uYCaumzJIic/G0OS5OitTEZyyeMMQ2mg8d3QBOwx+gkxd3yd3wk9lxioA9s+7dupd8iR
         uTyA86bjQkUU9cQLqCcUV8XqhG6SslmO6hQc2WSteZo/qeJPaRwWw/Q6kCcjcV3dnlku
         4pPF95KjVfaO5s8tHB+SObTwRbw8mK0v+0A9nbcIezv3jQsMgXxvpR9BYHZJJVQhJoD1
         pbkX2DQpo2qVAfR4gv+qYiQJ9sx1YioXZAwDPmjZ0iBcujRhj78i9CB3aghFjcUTeKWh
         wF1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=44ksMIo23uiYHPriRBv8WByv9RKGf4Q0F/qdAd7q7l0=;
        b=cuZuaIXKeCpyBI4S6LnfXgFSkWs+gA/Oj/LZKPoQLtZFPj4MomKl29qmqQ6Mmw+ZJ8
         qI9PMaSkd3KNlPamvj7pCi3ordmyx677IQNpkm6g/vhjxEh88e3ofhusz5+M8FD+i7uD
         uGTrl2U7qeNagjJT0lJW9Zu4eYzIrdHrYoQFDq0q4piiiiGahvlIck9OnMEE1PGmFBP2
         JpYQjgseAwNl2sSMGH60D753edkZkGDumnHfzCjsFvCZElT3KcqRa09YGZpdOz9mohv5
         kOX0g1vdvO4ZI/rJBx6vAzjHznEGsY35CUzZVmHJHSEac16Qh4BIw4TLxFetz+D41I2C
         HbQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703285; x=1797308085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=aCoiZNQ3sOFv0E6okTAtwUDTKYiE++67TL79SrQqza3yChb8LteWYe4LIuTmn110fR
         QfNLq6K13G/1c8hMvzJSfJmXwkzjvmsO3Uf6uVV4mrwepsLNGILEY1gRpcMB/18D5ELj
         HNKRDvAOHY69dcypG0d87vmpYqfzevD5/cqMpvk1GVbfJ4MuCLKMiyrwEvD3oB35SNz+
         Mjd5mz3HONJx/WpCeUGekvLCNgj8lSZvYmlmwWFfkZPBOM5B3o6rfspesIo2RUEFmApE
         O3w4ZlHnrI95gF6gzfvVpmTDdN95qz+GCoOrR0LpX95UQoShqfNwA+X/ULKUL20xCJZn
         we/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703285; x=1797308085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=Jsu/DxX66mK7EfUiNmrqV1eQYE+7dcchmUD8L9Hl3ieCy0BZLiUjstPaGSgNUJTYdv
         RejSM8cz2VSRJKsiK1mSfQ7SWMMjrqbcMKi1yIZOKGdsJ5SfXzbRi+RkHgP3C2Ez8iaY
         0egiYVj1nQCnPuMbr699TPB1B1MISOB8i2NyosI6fbHrxcoUblMnKgKdLAsJLMHz67oI
         SerVLyKvFsWbsew3gsW7FhXh1C9fBecN+jVqzItXTZ+zoGMJUlL0hVpofL1uxgeVMgrk
         uCcFxN5mDAB/gZ8nK0yRecpCH9JlcHldiyAnju6QSnqDSeRFxHoVApmCJBb38v80fbzN
         bmzA==
X-Forwarded-Encrypted: i=1; AL+hErGtomFQGj/U3CVV7LXPIjdJKDplLLpATSegrXJ+pRjaT/UKewBfN3rU3bAMOjGvqvGvw1ZO1GYXSpqcdIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeyhIMBQ0qMduKoIwbGYAvBhiqlpiJEGwtOASggyUT4q9VR4PZ
	UbLrbYPkr1TcGhx/YS8wBMuo4hAVM3pyEYis2YUIWrNr4LB7ZTtKTWv5nNYMhCgDRrCtw/T5Ddn
	kGFIk5/QXTNsL0N/JbLDSBJC6RxDi+90=
X-Gm-Gg: AZFdTZelN1aiXv7BM4wkuTmfzEgJhIbz2xCULLiJ9PJr9dMxvKqaBsXvEhJ1xqgoxin
	nZMX4NEHpV3B2hdzrjXW9JO5J9/4Aw4WvNP7ygQohN8Rvf/lIZi05CQFzv+BPR8idwWUOvHZu5F
	KsOxGXC0dV80j/J+zNWAsHPeqf4yDE7jXzrZfkOd8gyITDGybh9WP2EZjSSJBpd/F907+n/qTfN
	5rNNOjE+HhMWpSTB1uX2hnwf3Rtj9Wo//ziF1rZogXqeG5mWBvQ2KFro1XdBln1dfWLhsg7a8l5
	Wq5Ri8lrV7sAWJ6ttpjz1xqmPMc9QXgd8fRpM9loQe+mQPvIjBFH6KzDkIXiSuiSCcEKZo5P5pJ
	R3fCo9EHMzW81X36IDLBBks9MfdnJhyVM8OhbcV+OTYdxFpel1p4loZbrIjHo2KdJUUx6EB3qB3
	Pqg/Hd3aSXq4v6hcnf2uDTjQ==
X-Received: by 2002:a05:6402:3719:b0:6ba:b1cc:a16b with SMTP id
 4fb4d7f45d1cf-6bcc1f2b538mr6494947a12.19.1796703285389; Mon, 07 Dec 2026
 20:14:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207175250.1097664-1-lee@kernel.org> <e460478a-5bec-4539-953c-5fce80c176cf@kernel.org>
In-Reply-To: <e460478a-5bec-4539-953c-5fce80c176cf@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Tue, 8 Dec 2026 09:14:34 +0500
X-Gm-Features: Aa3M54rprSE-YBo0m2BgO5T9ksrb2MmYYh_yCpwyPFFy3XjCDikwsfvC50jxjQw
Message-ID: <CADqcGBnXOEfQ4crfoVz05S6Mp4-06qeCQT6y-6bF_Pd3W+NXzg@mail.gmail.com>
Subject: Re: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs across
 x86 platform drivers
To: Mario Limonciello <superm1@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jorge Lopez <jorge.lopez2@hp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	platform-driver-x86@vger.kernel.org, Rong Zhang <i@rong.moe>, 
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
