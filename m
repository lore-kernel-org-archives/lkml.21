Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180822;
	b=sWssThwV2PTmjFi6pG0Ay27y2QDTAofrPjLHHvyE6VN7uLqDrL4q/cPEJwbSZtgtbbMo
	 Mb8zJvrKN7iu2m/+KM/8Etm40tpyOQyYQHlrwrmee9J3D3WwwC1bCgZeVnBKLV1aT390F
	 Fezbvt/VLeg2yKHJooLq2lfQI1gVHCAkbn5wps9s1KUBLcptXb1x51byHwcJcUdx360ze
	 ui0q7Olh5KFI0TQEXcVOMRebrbNVS7nH+BljIaYcQLcvsPlM+Djx54JbJpNGxdBtB/EqK
	 bql06jj5tTdQeg2LSfp3XmkaJLJBD2iUeCC8W5CEaUfJH/BhWbFsQrQHSSxfKEuaoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
	b=qkFACK/gJ97wAAjod41vN8Q57BRqcMGrvmgtAP9GkSjzQXtNyqqSsM+bTaVRn/zW7vWR
	 8a1tZkkiwiJaE9+LFFGTemWIWjtkrsATmmyhm/uiqXRFEAFFl7CstZHCwE6t0d1NVPCSH
	 kWXHWc+1tiYRfDHf0P5vaZA7dgVXn/8xY54iGj2zCC6WliRcjVh61Dy2sGITCR3B1pKQ4
	 CUPCX50dT+VlIlL1Vcb/PUQ1FGbvo1UnqWooAQuhFQWDLVHlPvK01L9Ki2POcw4kAf8ql
	 e4l33Cp5xGmI/fIc3+AF1kUAa9dbxYrRKlr+xk9ooWb+mOSC48oKlioiCPkH2SiTnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1553C606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1553C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UolQz6y0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25205655e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180820; x=1797785620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=UolQz6y09IEPen/QztUjc89JRY2uJGv2dLvJLZ1JqmCNfcTlA7Z2sSiOj7JDc3AFFT
         ir4/TYCgm1jCvE6JfbmSshlNzIWZ+shUkoRTjH2VdYCxJp/t8fmmOMx5Tc6MTxo4+o7s
         mLVULkwMj9mNdGU6Y2OujOHemiwzFnCUX32O7oxJicS9eEuwDfvREkj/TP+MIU1qxskY
         R+QxQngBcmaP595oKIk0KFrwbbJuCf34E0ILJf6Cl8Z0MwlewkSnBs0POM9mmrhUVmgb
         r3n/UU6Wp1tBJ3SeHnN2Li/wTHwI5XIg5MtHply+cBUptlwTJveITdra7nFL7HKdxGga
         RYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180820; x=1797785620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9ZhDJjDovCXZCdnC7iZeYtu301+pm5UaR9bosYotuI=;
        b=Ww8szW5GHSX6lea3KFsOb/GfUapoWA2bFS23USmleFHS+kWE4Zp4WR7sHa/Bct4+//
         dvDIZ1rEEJrn7F0y9yyGLiPyXuEyffVkXlhqbJodWVQrQ1Ec1XPihE97ZFC8ogglW/pR
         zATCiLoVPPUTcaluylQdUYwuA6JDjNcezeD0Z8PDjqrADrhKYyEITBRdsW2oSAS/lZO8
         bvFKaq52E5YGkoiRKCFjX3dJ6zW/H0tiwbHQedkCL3EBe0s40RdwkokL3osZOd8YtNBH
         ck8J1q66IwdYF/fvFYKh+Mu/8BAMbaN6CRJNs8ZIDONtNuyyvhRRi4rijRNOIjkCJUJW
         D9bQ==
X-Forwarded-Encrypted: i=1; AL+hErEmg8ZsQT+2P/0UL0ZlEZWNz8csmkIZLuZre7zuckxVDChrcSMotWI7AjlI/CZ+ktFb5hGGLm58H7Fd2+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QaUrpdiiMzAmsRAnK1u1JqCX5r0g/t8vhpAk+bemObnhFe1Wy
	o6eipxzmcin0zhjnM6uSXyFff+payoGQN/FmSBT3yX805Hucj4oAmsrz
X-Gm-Gg: AZFdTZfuyEfoDSDyv/bsp29OjMTW4vUGXav2YA2e9VWRB4noxA/cSiMRzyFHXa+UOMK
	UeiowNHDc+CTW69zn0bwNh+Nk7nzIOPxD5F+u7A5XWwdtfqOQSAq8B/ttjGuddu6y9reY1Ml+qB
	s3eAMyuhz1NY+SNynf5jW88QxcGMolG19DYzIjJkTvXCrk5tmE4ddcL1+cP08p2lVgplmUBYSik
	IVrXUwh7GKdKDHjGI0Ggq20KVMUyWGnwVzPHthkhQV+9zIa5bl0+2+WKfec/57FY1SnPv+oGYJE
	qnOVLv7om2+fafoYObDyK5aZ7EW0GYad32QKlnRaSqIt+V1BwtdZaPU8/oS5lOj5tf+puCcGgU5
	eS6uYe9ZuSa3hbn7yMnLDoBzrj6z40CIJcmm4TZb3vwnXZMDlswr7oEgEvd0iEh5vu6dVp+yUmZ
	Vv9RNyS4FgaZQAx8lxv771waJmC3+6QCkePa4hgQmgn4p9DukcKQWVI8iHbNXFft1vSFOtIu10d
	AHfNf7BfhO2gXYO8qCmsMVWgQ306f9yjZsUKOP7VeCOuafQXdOM9Nj3GJc5NNdQXzLcuBIeNAb/
	w1qexMoC9+8TfVqRHMVygC+UY/2L/QLUc5zefPQ2p4idKz4EmFusRqO4Bj+troKV/JVPACFtpg=
	=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr73016145e9.35.1797180820274;
        Sun, 13 Dec 2026 08:53:40 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm197100865e9.0.2026.12.13.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:53:39 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 13 Dec 2026 18:53:30 +0200
Message-ID: <20261213165330.1850-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <ax31mmrJkgbiZXJL@saturn>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-8-tvlad744@gmail.com> <ax31mmrJkgbiZXJL@saturn>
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

Hi Sebastian,

On Sun, 13 Dec 2026 02:40:15 +0100, Sebastian Reichel wrote:
> On Fri, Dec 11, 2026 at 06:16:08PM +0200, Vladyslav Tymoshchuk wrote:
>> Do not do this for the SC8280XP and X1E80100 variants, as their
>> firmware sends no notification when a charger changes.
>
> Is that verified/confirmed or just an assumption?

Not verified on hardware, I have no SC8280XP or X1E80100. I took it
from commit 87fd20da8ca8 ("power: supply: qcom_battmgr: Notify charger
supplies of online changes"), which says the firmware sends no
notification for the charger supplies when the charging source
changes. That was tested on X1E80100 (Surface Pro 11) only, so for
SC8280XP there is nothing behind it.

I don't think the check is needed: the filter only matches the USB and
wireless property notifications, so on firmware that does not send
them it never triggers, and on firmware that does, it works as on the
other variants. Wakeup stays disabled by default on all of them.
Unless someone with SC8280XP or X1E80100 hardware sees a reason to
keep it, I will drop the variant check and this paragraph in v4.

Thanks,
Vladyslav
