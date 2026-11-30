Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=xbogx6UWKuYGmpuF4Mx1H49rEezw0z6uzlUBzyyJHo5FFK67eL/4wkBgpMTDz/GBAyPK
	 MS3CEmgidLZJnRrr97yRuiTEciXYFSzQbux5EAIES4vZIchc8bjGz1jmE0Ozb8UrFuPrQ
	 po7poGKE66Hj9g/hrpYMUDUGMxbSXNdMzot5yxSQoshnCyT/EUJKpWBvMn4avCuLoaJfc
	 vjWE5xcGDbMHQ4XXKD3GBXOT/JjUd0CnkDLKxNOmWfBCwaC5aR9zySJ8salsUTDqUwRaH
	 hC7OwqYB/STU7EVVb1oaET6LJwfK5QBnR/idtHwdKgAM24wOw8E4CVMAE3t7lDwY9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=cC4OTp8ZGt0vfbQO1tGfHP+X7TBu4T03CDPEdHbyJAaANfnBYEmz87OUyQPmjA2uwO7R
	 m/uNIJtzHOM0EYiXoTAa5+IIfeaIOn3QkrhOY7WD03Qdhkz1C4MKt91UwL5CsbW9ZFwxh
	 /YvTOnlQDEuC852FWwvpW19T53an+ODloWyaxd0Zi6OnVSkmr9uAPJBw4EwjC8QDa2zas
	 KXTZKaQqVGd7iehesIgLLYfoU4fSKJkzPLu4yMvB4xe7Eu3a6+rlqpgKLcgGkY3JSHxCQ
	 D3NWjI6f8a9NLzgMD0zrE0sWD/ge+5gBiHYEuU6lChH1tKFu/9SQfVilTGyOVRiwoYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFF3606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFF3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae85add512so91112101fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=BdjVdZsLIe98ozG2oOa21RUnBu3YM7ko1ypV670QR1lTMY9JtULb5QPyBsE83z3J12
         wnrlnMRtVgO9GAaU3QnJuzJUZIoZp2vhoLPRil4LEAdh48UckNS+NygPCCG4T2xDRXe2
         4emCimJc2LW46fI+iDb0Zi76RspnW4tifXYAXfBgsR3pjcV4GMZy8XfwQTnuHjJfbhFb
         ANcPJSUZcWUHFY9DghRdd9dZ4D+5LQmAWL06Uw4loErDK0mTaR/G2c0MlHWeTR4ieQ5G
         Fal/xfBTFOlTYaanKzhOxQp+VE/8iXyNXRyYtEWmF8jw89jPUNghRGpqUberx1WyS7rj
         BBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=JKhcUd7YAPwHurF9ZuvchBXi+WWRZE8vvRUu9EW/ldKnygoNLJPwOws1e2Mxb2AwOt
         cqMET2Bz2ocsJrtDj5OkGPd7iyaPUzX8Hj3/unB+Dzw9bi1rRomWYAEMxEGyJE1LF64m
         EOLmffPzFZvUFBmYVaRweLZK67xgYOr1EEcEfi7oPoSLYhmmO/upyYtV2Dgj2LfljlRU
         CMJQOVnA64pw5fYfCxB9Oco2ZXYG9RgisnqJF1Z2FFtIff68064b5c28ar5E7lCwGpoK
         Z5/VazZ9CMApU7n+jyW0gzDg4tJ9FEA5Lq1RHk7bttz2WSFJ3hI8NIfJzVNt8OrDYXnU
         9Aaw==
X-Forwarded-Encrypted: i=1; AL+hErE0XjB7cH/R7TpclvSd3nIO4DKN07nAdHjC7efzTyoxbMllrQWxFUIrLgM3+JdkRu2HQhLozEVniMjlDvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z99KWxjoYYjbmIIXrOSYHdNi3LBPjZcBl16bxp64PavEaO19vvd
	d79eZTS6fTcVhyshlr7HV4DTUSEufe0eCAqPJSiG1/hdFUMKR8rsU3ws
X-Gm-Gg: AZFdTZeV4DYj8Apg69HkEyPL+pmPb6hhdtHIxb/QNjI1dcfGwjbtmanGv8v9g/nfU1y
	958pAsRyPU56gDWjUuXl2dDC+OP810I/EwMUvxIl1pGVrxKqJQNANWmMf18ejv3uVkuEg4/n3RG
	M7zgw9VgGd2GZhB7eCQnjdU8qzEVHt7oQVvG46iSJssLaoz2Par10M1DT0lflCYYs6+vVXfirXc
	QdXAgCfMTKFGGsA4HZIQeiUZWqaIQvQCDSXkWow+qhqWSbSuA1i8xolIkhxvQ1AWX1PrZ8QfVTx
	UbnPDu/glur9zDraBhXM/zBecnWRW+/NCV6NG1nEyAtiuDrsd5LTIY2hXuQGJrEAZDw90VqYZXh
	GniBK+EDorPhcv7iNTrAOx+zKPKffZ3eJLYOMdfg94MplwGi08VveTjZ6ubkkBtboMgwmmkRP99
	B/8JCAYPY+3KlSm1git9HFuViA5TtkcqVSe8Tz0c/tBYxYwsaYVSXpDETwJoSjv4sDfkTWs1fWl
	+ShcSgm0ZsLVRzeJ+KuGOmmfybkrm8EeXU4GXHIjrI/ILZHuok0VO2PUhommOry/LqUkj2zuIoK
	1XDk2FgmQy43YXcQvRBLBBSX4MLFkOjWLS1sic/2apqyOHnmBkZCcEhKcPpi5f+fVIUp5mV13jM
	Mm+HTW+SP5t95zRB/Jz7Y2lIRkKb+i6ik4w8tBU6H+wSQCUGrpwJPqIRIIvaRKD70rJtu1khAeJ
	RaZ8wJ6kDTE/bzGaqYp/QMUqQxui2p0dOcZmEoRoOyvwF+GsYv13Bl
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
