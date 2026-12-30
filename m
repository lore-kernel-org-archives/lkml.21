Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648458;
	b=ALcI7YH59cNnsxrQ6YBiq7dZrIaF1yOADJr7SZMHvzgw2Pqa1VRRhG63+iSzQuIaAZ/T
	 5lla+lzQBX4iLGjOiMtFo0fKf/V1NdJhC6lRUTddc3878s/Piv1KLVHnQ6Y4Nftr5+/rC
	 NzfDqBC3V6H/cxMMcpiY19IZS2byY1G6TrC3KeAOSbsBWjJ4EkwiXakmbkuX0fnpG3hDV
	 pe5Z5JlMXwpFOWXmb6U0SO1D4sDnbbBno6ltYUnnl5U0NU9Qw31A8xHIsF96EqkGy7ahu
	 PJbfECaTn2VR3n8BcXe14AF+9CZ/N/B5C7ARJMRT5KKETNvMlYggr2GxAz++dG+nQ1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=WOj/jgJjbsjROfaMKX0yBHpsNBWZqvsj7F/hEf6PhwNJ/AfonHQj9+PGDD0pYdJz3Rud
	 ahi42ot3EAZgffXTH8V/KtrXQuHM6L+wi34xuEfTX9JQOshWIWaNnnwzGYxqV2+wbaeSn
	 O/s7GYTiVvNvs1mAB9QGG5MpwmWbjEXSyTvo/nr+4k/mjJIJflazSxEUbzDW1NCxzU7Nw
	 B7L2T2Qi/KY6RqEcXnHKCz5NnCQps/eBPJQKj5VITJldrcK2tpSc3flYn0v5DV0eDyP5f
	 UW/ppiCc63RPKWJIYzVHJcG9SN7amWtTXcxRwqDCBZd/p3SMlumMRYAaYfI2FSjYmtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NENSQoUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC36B606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC36B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NENSQoUP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso1075510166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:34:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648456; cv=none;
        d=google.com; s=arc-20260327;
        b=jQLCwkP88rjEBdf069QDqj6axMwGdKw/L6Qh3X7FiLbTTEC2mGXWNQjefvvImAH/CV
         7ZyAdqSDL721kymFAoykofR2JqHaF/hyhOMSzT4TRhSeHs2CZs0vh8N41HnbyGAU7gjP
         yKD8aO+S2QsirKIALEeNrmwHmeV0gX1rbUwWresU4LW769n+98WwFz1jQqzWN5Tm0hV2
         P/Z1mBkYhy0M5lcCoKF/pajr/CBXlA+KEzqtAU1bBinGA2hDOvu2gCMwcjNKBSHXlIHs
         ro10LE2XDxgZ9Ds9+0nPY+D+7A774UsH6C5E1N24dwiWrY7fWTmVsmsSU27u+LsZgr7Q
         lkNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=Ras0kbA9tAD9YihVp8DHU8W0iAHmjjOslmnbN5dgueA=;
        b=smHY+FM7u5Mh7QOljgjCsm0pS7/+r7dS6Ymnbgg3TbJNizpOBrtgh45q6S2jCmzIQm
         XfA9kYrg3Qhtci48aRKOYHnfJdiSupQpW9VFsSzfdzXyGTGb1Y0q9cKXqiwAy/dI67gM
         k5MeT1o362ZhIh/0tjvFIL1KsUW/omylgLj3B8SsNOrmxNvFBoNCYzpQxfAS/0ilDFW3
         bgENFIhHTXWavnZ1V+tkp8Ip016GIsryi0qfSEctpYgE51lwq29pH+4/jzeKEoLefGbw
         1AXhHOQQYqNZILRyt10hk94IlrpvOPEhfFtv5Xi3TPCQ0FMtPhFi+Z4HCmsMBPek0Tnd
         qdjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648456; x=1799253256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=NENSQoUPxyOHQh47AorobrfqfMYsxxzxJ4PUaQ0eEVRpvxpsarGudEgg2Wlhqx8xwT
         ga6jxBcUJzh7xg4ggXGEEB/p00W59gj/XBzfOO0vFBbzEjz5cMvlPcAIgsEFtWHQheMx
         U/3EkmGHLgubxDdJS2Ai4Q9AHvKyco2MLC6eptDlp91cn9V4mmk5E3jQdB247UToj/9/
         TeW+4ViNLVyJmP/gT3ag3qXPLxIl7k+ZA1pePCq4XLvVm+p4JAl2VtB4A7cky4dplWs4
         ihKcmh82MY67OtOe7QK1Fi6C2cb/v7xqBDj7k/qGyzJTN5y2l2BwLrjk2LfQ875uJtdP
         HqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648456; x=1799253256;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=1ElsGfuRB00kcq33gw9oFmv/Q3EPpK7WOMw1Gj8g3SmKCW1x+T2pTlCOipvUXn9nFs
         9qfFo35Kyfpk6Mwe2Un/9uSwVXmDMt2LzAkEAiohSZ/T1zXNtPv6yK2VspA43ydnNIKy
         HV7ojo6o1GYxLG1ZamnG7Y9M+JiLgOo0X2vpDoGr9GW4525HFVXlmlG6ITKMrMfN26+I
         TNIzjL5Ctudt6GiSUYW8ZpDNG8sbyVwRwyJEerf37giRsupJXp+ls+SzNnkQY9JmAbNG
         eR/ewFAzO+EeAxwmG+MjEzok9E45X3C/Z++Z1HMOerIExK3Pt0+LifXUO0FZKzhvMulI
         pYqA==
X-Forwarded-Encrypted: i=1; AL+hErEoAmE8M/gN0igYMy7pfHt9cCfpdsmr3I1fWgZzPt3SPWO44pgkbVLFy4JHa4ZXwiBKZgJ52BmTlbqE31Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQLynAgG6aPcdfW31yhdYGqqAFOxOFnCDpL9egYlASTEPF1HvC
	vYdpq16LLCRrY57j3yq1hzhoYlOtll5il4Ff05ceZbgVYaDwHGB/SS4v9gNYE5KCNuatEsiWo+Z
	6DWq5jmDnlrnInUsh3V2PxNVs0PbaS1w=
X-Gm-Gg: AZFdTZc/BHPmLGsufly2qyBUUFjmJTvW/B+LM3rJrjyKEWeGurORxK80c7kp31g9jOP
	hP/emh2thjECtJ34NlGUqa01fR4d4j8Tkf0JAs2bf5PNQzQ3AV96H/8rl/cmfs85n6/AtmW+/iY
	o/exXWUF2MnkK8pPpjCiGde/mIvgVgc008DAgrqLfT7rHDj3ireuM9FaNoXg8niO+gYGqYIVpjN
	PueAspZEDTreiRPN/XokFkq1o0at+2CyNyrkVtnHtvUwTnfcgDOF7LABASy1BcnciF0IVYafK1U
	YFvqQiIf+1VPlRz247UVQ+dkFhOuxx0yOChHtqEFWhQxZ1o5cbK6fw8KbT0HgTEYbZN0JLJ+cQu
	5jBgn2QB0nc15pFx9yI2BkjQE44CS/BP8A31/1CB7OadhwCUykVaoEUcVOKGAekploqvWd3dZOa
	cZp5nQHBFUAuyC2obKeyWhZYP57n2C7Jy8wRUjy8VYcYpOUQ==
X-Received: by 2002:a17:907:859c:b0:c51:e671:1263 with SMTP id
 a640c23a62f3a-c59ea8041d6mr1520493066b.14.1798648455939; Wed, 30 Dec 2026
 08:34:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230151106.6320-1-me@ciderboi.xyz> <20261230151106.6320-2-me@ciderboi.xyz>
In-Reply-To: <20261230151106.6320-2-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Thu, 31 Dec 2026 02:02:52 +0500
X-Gm-Features: Aa3M54pA6foDdPaDztVzzOAZalchWersATWr8bB-74I_W3c0rQNvOz1QKppXVoA
Message-ID: <CADqcGB=+Mg5GtGBZVS+De7JU9BFV3fFcX5r_Q_pjwbgTObEZtQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] platform/x86: hp-bioscfg: Skip unparseable
 enumeration elements
To: Nitya Naman <me@ciderboi.xyz>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
