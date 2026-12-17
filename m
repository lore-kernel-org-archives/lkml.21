Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492629;
	b=IGHu5RLvTuAKod+ynvMFOCrOS89jJ/yTVAcMpNkXP5xNmLv+ga8wmlQmS0aoH9o1039R
	 VrgsWFRul+d15b6PjWsjro28ND1eYrmHADsHjfeFsDbotUrdZK/IWM497Qc4ay5KyTqkm
	 NXNl1ZU63cvGZamTNtxLY0b/kAeIYTTGYsHcJw7+xSkef+zC6ripBqPNaWveyxuq7PmLj
	 tKcKQQjowYOpOX1j1G8JuCcddHbArZia167DDJtEcS5L1ouEOIesAhG9HI0LaqpIBiTQK
	 dsHipO7DbtVCCOv9z6W9d94P5s+j0x8INrnJqSxJN8Xmp7orIydD+rSE1HBCnAJlxEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
	b=SZ/0RwHIYrMe4voo94v4eAh03mZxULYWNxV7PAg7NMNfgeTeUS+l4EnTukdqk7TmfFHd
	 GJZPpfRS3DZZtVQTx4eysCJQottTBnCbSBNRwhWEBFm27G/svumDzoYKhEvvHHJ2+5jCn
	 0JBCW+CH3iV33WUMTth+SgokAKD+Q+7xyAjFP6EOCunzxYYYwLhMDIAU6R5RFJXYI+ZoI
	 TX0sJ7eY7zsqBiFD59RnFlf8W8KHSXL/76cfQuEkkDBDOqEbRRfugX5wMh71B+1uCZ650
	 FuEdZU+swi/uOFJqH0pfXD9ch+uHwPQjVVSnexfD4ydULlrVv0ckTRuFqPf2fw57owg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD78E606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD78E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so298628a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492628; cv=none;
        d=google.com; s=arc-20260327;
        b=rsGD8muAk3n/MvVkpA1VkcUte1OLiud+YI5HverHtiOjHVxuucKWcdv+Dvs/r/+PpF
         zGp35RrEYUANj7RJtbZomOr7Mp/ycchSrUyv5uIn/1I8I7AtIA+leQpsCQmYwjqm10CU
         wFj6fbsm4lt9wOkOVH1SNTsgSPb0XvITxyfQJ6Y3W8HfhLqu7eFCwAuzcdebOD5lJ699
         DMWSVdUHywO5gfvyZk7E/BseRLtYaEOOrLxiqLVrNJVGpzeoNPOPiPvtbE9OYcLsgh/f
         EeBg31YlchfC+ZLlOp0TpxKQH73z/vLC+CzNR3VpNYt02oVj2a0JsI+KRd479jobQz8m
         joTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        fh=SE6adz3Ysjhj94Rm4znk2v2Hd5TYCDKIzvwO6i6zqmQ=;
        b=Dy+Mwqm50jWpP3NEwE0Gb4nwhfWYsms3uB6LuKNGwJs//6lhX+kiOcUCOIiwoacc/i
         CRaZP9DwruwnZ8zwqaO5oqS7bu1tHcLyhK9tyPAyjj0sK6W3rB8N9gcpYe1n+5zvcR3f
         03AGsc9y2bO17Qk/U2Zr5Ryvoug+V8BoAosZF9mg1noj61cobx6CkknmWwVDw2h2/3du
         Rm75Rc9Q0/GpxBnudSOLtpcwGAdE6il+V6Aq3r4i+EfQk+pkqlhY/snWU7puOtp38LVT
         yPmrbupxQUto0XZb7O14K0ua70OwrMNj7yGMub81qW57XfFTZ3iavd6qtHvc904YPs1w
         tNjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492628; x=1798097428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=Z+UWIAuQj0xuDC5AwIw4NIB0TnJpTADjrfdlvQUYylHz7Ee9uGdV4Mzg8/2OShNOLm
         TNLnQqtCoJwb/l8NJLpMLU8DRMnpEqAzb+EoMq0zxVefTJLX2gawThiHJs5k8l6M5X06
         ar2zoei7BsgUu8xny/L46sij4FACgGKfxV0qXe7ApUpYn7tEiqVAMQBtIUsjQNyoEWoE
         00XDyAcozeTOU9ldJGThioBgkwUf3Txpwn3W5y0AMAc0KhyDrO5T+ioOyJp+rovbgPWg
         Cgmrqal5bAY6AYt+YTZa1KzYZ46WRv7gpG5Ed2Vbf/bwFHoZ0BdampqvsSrFZJnRiIIH
         /IsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492628; x=1798097428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=UW5BDbevfI8iqoK7XJEMYo+6OQDAIZuvRPme+UIZNuT2iplWQyF9bAA3Jn/4J8laA9
         Z5uYtuS8LMKnrfzL6Pu8e+iIOGXOZWHsFGFVJozeDr7xQl0mYT0/SCiq1NHB0wIMJJP+
         BpRBtScuozaC22I7BUtqWylcpNYgY20SXAvCHLhClUney2pfM+xYhM6IRwkCIfFjDZ7m
         iR7sfEtjR/M1yKa5F6N5hucooMjizx8Tr7342jTRNydUThpupwvMnk82iLPLMaUTwHVO
         yBo0F5mnUiBgTHn9GgzN5hb9/0tIwPN6Sm/uYedHwcy565Fg2chZzyRza4+X7KPs8Dyx
         7O8g==
X-Forwarded-Encrypted: i=1; AL+hErEvLRE6G5zDOc/Z2Q/ud0VrTTDHGpRA4F55zb4XyLFUY4JRIi25CO6V7Evk5XTf11HrNZIe5kW4RT/0cNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubNebzxcL1L4nju/ET7OJ3z27ovdtX5VirsNvjIhTYWOGnzd1
	akT8G88hXncOAyCyH2w2RBtplyfPT3WEu32Rim4w35dI1f8FDPjv6AFhvPs5AqD2NikE8lzsiZI
	H0on1BWYS4fq2ym5NMsT17clxIXPF7pM=
X-Gm-Gg: AZFdTZdmexaSCW1s6Wv66jwjdDu1TOTe+dJHhA7i6vVA7zbXpxDAPk8cEpx4MCKIEud
	8e/30/vP1diFgoSXEdw2kNOOWrGAfeVoStuzbHE0YleXVClu0ipdTvTLlxClATvkeGgQpWjuYP1
	ZOtRustKfsuzFh6SYIxGZze9Zrl95uNVMYjsa/0xjpYqJcAERLIyCPfhKxSgHw5SCmh5HIwaZXS
	mvLJlyR7f0Us81j56KuKh3J0Wexxe5e8CIslJA2qhxfPlP0mv3vHtmgI6m1gLnSuHcIV0H6Fz2r
	WEUINsHnKm3EIJ7vwX5kZDKXw/HJlUO8+PfMhM1li2lp3e+O/UOfUBE15tsSopryOhKRNn1qurH
	B+7N/LWhSSDIplweAqWH3euR5C8M51SWKEzvb4mRxueKZpv6tO7iGPTukPZgPDdJzePkrjEK2JJ
	FPSqeovI/VJrnxzMow
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b96f55add6mr843295a91.2.1797492628151; Wed, 16 Dec 2026
 23:30:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com> <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
 <ayHt_maLIjz7onaH@saturn> <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
In-Reply-To: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
From: Matti Vaittinen <mazziesaccount@gmail.com>
Date: Thu, 17 Dec 2026 09:30:17 +0200
X-Gm-Features: Aa3M54o1ljZwJ-jqRKh6UvZq8LcpRiPZtAlYEX3YYRXvykRTxHkdO0iZVT_6NBU
Message-ID: <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org, 
	Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev, 
	avaneesh.dwivedi@oss.qualcomm.com, 
	Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>, 
	kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Content-Type: text/plain; charset="UTF-8"

to 17.12.2026 klo 8.31 Faruque Ansari
(faruque.ansari@oss.qualcomm.com) kirjoitti:

> Sashiko feedback, the ABI Documentation timestamp and copyright-year
> updates to January 2027,

I have never quite understood the copyright year updates. Why that is
done? I have always thought the copyright year is the year of the
first publication. Year when the copyright begins. I might understand
updating the copyright year when major changes are done, if it is to
avoid copyright expiring. However, my understanding is that the
copyright expiration is something like 70 years? Thus, to me it feels
we should keep the first date just to avoid the hassle if someone has
copied the work and published it _before_ our advertised copyright
year. So, to me updating the year is counter intuitive. Well, I am no
lawyer and there may be reasons I am not aware of. Hence this genuine
question why the date should be updated?

Yours,
  -- Matti

-- 

Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

Discuss - Estimate - Plan - Report and finally accomplish this:
void do_work(int time) __attribute__ ((const));
