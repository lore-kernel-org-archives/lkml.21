Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005754;
	b=qOSvGtNpxTNw5TRQPhs7/16NJ+FF4qR3sekVJaZFo5BZY9OutoYejF8A+WgGBraJNSxz
	 N4mCOSfawAi/YUClkd++47CavVgF2ilr1FybVJzjf0+OeltPn6qEb+vBl6FEv8qXw4u2g
	 QCMeYL2p7SLhAHS1I3Fi3I7bIWYJ6h9dXI9xreuEvT0UXwgx417XmdT/SkJiLJHmTUpqK
	 YK02LHXUjW8SqrtZwSec1r5xz9Pcvs2+yTtDod5JI3KP3i8vXwJmPm+RUBytCkVR1pj0C
	 /bzS7lRlix49bSURGCQQydsWgO5eLzDmh2liWC9pZDJoxXdnM2rqXwBCytYxXb/E7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
	b=mDXvcyUfvqrtsR0vGHEfhkd5JKmyMK6zeuFak2+Jsql9804njTLmGBdm+iPECgdNzT8T
	 DqjtL3l/i9/qxxzgD1jvx7mL/Ke/0037JKXyz84jXa0RO5XaqgyrxnLiD5+43DK8Y/hVO
	 LJ2JiH3xej+odhxaPwRyuIgSI7OggaQvy+G6k+jm6l4MSZ+9sPL3ymFiroyKaQS49WEEy
	 Fbg7gFiEzcSAJWxD3rtgTqyfAD31Oz1DlUT8JzRUP1wDPerYAvh6lfgPGnM1hrVyQHVbf
	 fHjI6CZLvxLtnOwQcvYh+58/6QzVSMtYY0/qiws/XvCL64ur9R7wJtqfLC8J8cdccWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A1C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso596583f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005752; x=1797610552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=bZ+R7upX5B4yx16O4nnwwMPAJ38+6H6lmH1YX48upCziOqGfuB29lYOWwYgSgyWvE+
         PffqvOBrHSXpSv1UVLjwDICuhuPKc1J+Ix0k2MIuR9fVyyHv3t9bRjMIJGUyGoBlmLPQ
         8aaVLA+6GCmf106TzDvY0SrvrLrAOMT0wAlQrnURuthmHEyhFAFnLKqphV/AQnjUd2yX
         8pBJC10tX8qpOBBAA3XBBxjHIezr1rQKGS5G2mZmORkm+m9FpAjksqI975FN3yX1ZZ6Y
         sVOqz2vN2X1gHIsFBOUG0sAPtuJWTytUkKT2zC3PbfixNvSah00PKEL5wObNePGeluv8
         Le8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005752; x=1797610552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=1d9a6HfPwsvgNURZLkgS8IHT0tgaN++5tnssDQeSbTZeaEFjcsZ+Ql3AQc0PjqVya5
         VgUNucYcJ1J7W5xhBLGhvxFT5yhUTzoFQUGBL1ZoRiFJOJEhjbQRxmnaU83nzJyTNM9P
         Gyd7NOE3sYscGZr1Q8Gpmd+ZFm+fDTd5ZkEp4CVN5pdEzdrRl0RJfRNB3ILVW9qEaQhI
         m88Cizkt0RHCH/ref7kh/0osHFtR3Fm9/5iNn9g+ZlwX2FCcnkVlhQk9vzNwaQp4NlC9
         Ermhh1Dv+GISujylqG+P/ds3TClGNKK6OdSyFt7NrO78Aa4l/+jy5BVqU8NcELu1zdo9
         lEbA==
X-Forwarded-Encrypted: i=1; AL+hErH/JWU/dobgKqzIzjT/HNG+SZFJh6VA2+GWAo678kGNfd/2D4NfWu392Bj/i07bdjqV7AKkxqQumGv0ewk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpDkNbaT5bsV287Z6RUqBI9o2J4Fm/NbABMZlwwddNCZktuiK+
	IOYf8PXi+h9pExdx01fSrEBRXkbSxWumI6/ww2jkbvV2NqQ1Yejhw4cZ
X-Gm-Gg: AZFdTZcf4QWxBuTfn0ZvmhXTSRnQ+Xv31YHTKyebJkqehIOa9A8zua6nEHz48ommu6G
	/SKzquLJFo5dE8EuRslqLG0aOM9mPcb/VxVTqc6PVbpRlNkpBiRT9L3MkVuBfG5u+KUX3xmCDGG
	qqWmtRA2fdDWOXCBgSSBYSlLYpisynHZnD4OIIOyUL9V1O+5qqJ4Rs+aseM1pzJbPXXjYW2iU3f
	if7d/CoZkhR4375uyt3sJmhb4OKS1OqO4FVjhboXwx6rwanJCpdoLfb4ss3SDUT1MTkG5O16nXN
	Mf6PQ/hS6NM2g8HnOX6oo0ZvJLa0aHw6Okkv7HjcxGE9wpV5HhfVohT44AyW1ppIArfhnCcnm6W
	YnjseWXAhzmy1KwkmIRVzt/z1bCoMUm8AvmSleDDIgiaTiucF/GBoQQoKCW/hOAN18NirfVlwXl
	VyopeVJrWeOLVmjqJ8wBA6IQHV+1g9wNT6o93BZTymTf2PQtFFCkcOIR57dMtBGrSdh2MwunaLB
	Vq9DPA9alAH6Wkb8qM46oGC3K40uUyXjQut6nH9u+M1DqtWBZuI73mHmZi6y69PIRnmYVr+tuKr
	P/CSPf135vv8JO7zbj90SP7mHvJls2OcBZnXyfkexHrmjhojjvrAAQtOV99LBpAX6EasHu0LlaS
	Lo6BdaslZzBLA9WmZOA==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e393813044mr4630208f8f.25.1797005751706;
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm3490661f8f.5.2026.12.11.08.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:15:41 +0200
Message-ID: <20261211161541.159-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
References: <20261129134442.579-1-tvlad744@gmail.com> <20261129134442.579-2-tvlad744@gmail.com> <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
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

On Fri, Dec 11, 2026 at 04:52:36PM +0100, Konrad Dybcio wrote:
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi Konrad,

Thanks for the review and for flagging the Sashiko report earlier. I
addressed all four Sashiko findings in v3 (ucsi_unregister() state
reset and lock in new patches 1-2, ucsi_glink state re-read,
ucsi_register() return check and Fixes tag in patch 3, and
QCOM_BATTMGR_TAOYAO in patch 7). Since patch 3 changed, I did not
carry your Reviewed-by onto it. Sending v3 now.

Best regards,
Vladyslav
