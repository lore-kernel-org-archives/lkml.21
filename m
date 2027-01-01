Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835174;
	b=5JghApsaP3lZV8eMfrg4O5idQFpiSYPmGhRkE7auVRb/Gq3Fvr+uWTVtBqCSHu5D/qoi
	 4Tg4OM+Wg+DgmS6hrb3l+9GPWP9+pxIALamLyLG96cFLwffP7kz/qZQsYwi7L6Lgmp8HB
	 SeAi8iqfcHr/vQ3fgz/2fqP7zRJqgfBnfapSf19j/AH7RUit0BF5MC+6T6ZWSEEKTjfhP
	 OMvsNC9Ei6J1Uxny5se4ydBT5Np2pxZZDGxxk5vq/Pze10scE5aZQ7AMZrQ7gscx+RYst
	 9xAmOVYuzGlYx5SyeZiQPT2/i5sKi6JOjBHIf4k+6QiriSr72AxmV6gJq7yp9sa+AMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
	b=MODtcpKyzEEVTrE1cahWTVRtlS+4y+GtU9u4AILCyW0WEfG9w2Zo59YQ6As4XSd1pfv2
	 jTxgeTQfqOo5/MUsRiZx7Qrod7pF5hP+VHIfHEhiiItWPej1JypW1DE0NLUNeBUjIJA9Z
	 mf4ULnFIJCg7t884BzbEsp4IjLN6jzAXNx7hetzJZOJ86Xg+s3v2R9GuBXpegdV78Kcoq
	 RS4lBslQXK0rSO+eYR5Yp0tQ5ldnfde77pCwNnuDUhIXVDc+zu1jafJdXxWieGc3hzwpa
	 pQsjv3EAgN4eFNso3JxJCJ2YNLljNJWuJMGEsuYR4BqqM28aNn0WUhkCTgZVuGb+s1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhSNaxQ2;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B6B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhSNaxQ2
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55fc7e8596fso96906331cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835173; x=1799439973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
        b=bhSNaxQ2hEQUtR1qXRFehoqSUmEwcn7tqth7F/CFLlAYsowzPpipO2b+SUDU9v6Ssn
         oC9ZxFHv2TTelmfsJ1We0P1LYN4YoIHs80RTqFbC6GF+LZTuM3tS1f+CPhYvRwtZmqTp
         dD3kACHjrNhpwXaoCjUtzd75wlH0UrEVL+xN0X90uE2ypiG/YHipuvAuvr4yki9iUDpY
         Hu3gNt133IkGKNPONMMUK5hcsSK7+OSZCU7F/n6+2e15c1XrDFe4yapGsifvL+T4Gs2v
         UmDHmNNNSZYUkZjCmbg7YVoiDJOUHvGJ4xq63XpLg8ElO9uqClG7dWOfWB4sIlD7B3Fp
         sCbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835173; x=1799439973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzXNFF9k1RXrVtGi2bZaV5WUDIsIQxciiH+ibOkZTHg=;
        b=rZidJ6ljUFMLI23zjGK0KCid2LA5or3Dy0QUaMRK45+C01SQ30Z7qlIvXcBvzd8wUp
         r2+M10YbIz7d2+1Ce33v2lNVq3PkNzEWzq+6g2RqE2Xt9nVZcsmvrPFnLXT7JCVPAkxd
         8OdmgXmBSA301GRKmUbsGmxEcLTmFfIDLkfmCVEcYe1kRC8cl9VCkehHbiNJB5s82mgX
         bRxt7o2RAli4aXwcJV5CnHs8deI6c/P7g//dlhoVy4Bh/b0jsyb2wuQhZjXPvB97Jar8
         cuqYeDE8aozN1bWSxSxVWaPFCS+vUmSxiTF4j2v1DpmZEZsNCuDugk7+rkvj/XGHNZ9w
         iiqg==
X-Forwarded-Encrypted: i=1; AL+hErFfzuGQsDTdKXhT5fgF++t/EoAXUmX/cPi6dODnmIUBE4fiU3H0NTl8LNcBPJf6pHmduZvrxX0/AxkB1LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBD9hIu0LMD/djmEv8lSziY+6jcthETBUo4qC9mQWEQWRgZudV
	IbpQMVPzA0DnwJxrGh6pgJOtBmn9hyCfyEDVoMHrxXMiSIw0szoIyoZK
X-Gm-Gg: AZFdTZcbLUbwtM1WS96bbHi/sTEwGHoZDkqMi68+ReaNwwZhxxIYpQiFJJOwwdxYbp8
	a5+cXa3f+yF5FYe8fvn+ANGtfOts2tYJkWTtQV6oKKMUd0ywaA1I1lJ6poIsg2Vg0u+QYHy1Gwm
	9S4u26Vr5KxFFwVskdxig0yqCni9hRTnSLW53hYZCq5BUg0sw9Oenge0i+iVZsdryAYRk+slEyK
	YZd57/ilwVRn8d4GPQVvwQqgJUXSX80DUQg0Hmg6oSL1RONcFy85YpqQWWMTDyc1Dp9aPdM+vIg
	SfO8/kRtV1k0Eqpdqyfmnvim+wnXvRHbrQegbLLw9+6IeVdPfEOPAJhT1qDodC3dX8CPE32hRPv
	neHf2DLeYuNBtnFYYklv3bJQN6ZGos+Z0YCciIlzbSQbMezz9Oy/RRlatxfDAsZpIbrHWYthemc
	Mdf82vItr8nvoqEYIB6H61Yd7k8+m40pkgHpX5IoLZbTJHchzc5jp8SDl4ahhzhu54vOtdthDCT
	MYNHs45akIoLSjy7rT1qelPieLmQqWVAaeXx9PiBGgMBV5WPruY5mx7XjS7IfhCibVw2xJ/D4Mb
	SacxvkfgrB1rK8q5dabN42AdisZkRXcgau7rBivQv/UuXR7iRhmsSa/yZo5tkDmNhrh4c8ga8P5
	Wi5KpctpJdcd6Dm3Qw7ZFaWPvV39pzaiNdWmOwfbMkIVy/jGpuFurKMIOtDtzWvSzVN6UOTGiY7
	w/ayixu6kRlKkZRYeQC5UJc4FEvTK2NsQ5ofD41u8NSPUlL8zkEKfkd1PcieBiLEibP5dUA6D1L
	h7a0SkTFg9t42dDBGCTsr/davco9yok9tDK9d0sYGHQm6PubtpZ0KtpDximxbjiHqY=
X-Received: by 2002:ac8:5f95:0:b0:560:1f68:e3e9 with SMTP id d75a77b69052e-5608f4d822fmr613291051cf.39.1798835173108;
        Fri, 01 Jan 2027 12:26:13 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:1176:ae85:f1cc:87a1])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm236474411cf.16.2027.01.01.12.26.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:26:12 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mahadevan P <mahadevan.p@oss.qualcomm.com>,
	Kuogee Hsieh <quic_khsieh@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 13/15] drm/msm/dp: enable DSC for MST streams
Date: Fri,  1 Jan 2027 15:26:10 -0500
Message-ID: <20270101202610.29834-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-13-3fb43c2cd6d8@oss.qualcomm.com>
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

Hi Balaji,

On Thu, 31 Dec 2026 00:03:49 +0530, Balaji Kalkonda wrote:
> +	mst_mode = msm_dp_mst_get_mode(msm_dp_display, drm_encoder, state);

Thanks for working on this. I tried the series on an ASUS Zenbook A16
(Glymur) and it doesn't boot: this call also runs for the eDP panel,
where msm_dp_mst is NULL.

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000580
  pc : msm_dp_mst_get_mode+0x48/0x178 [msm]
  Call trace:
   msm_dp_mst_get_mode+0x48/0x178 [msm] (P)
   msm_dp_display_set_mode_helper+0x164/0x370 [msm]
   msm_dp_display_atomic_pre_enable+0x38/0x140 [msm]
   msm_edp_bridge_atomic_pre_enable+0x64/0xc0 [msm]

Returning NULL from msm_dp_mst_get_mode() when msm_dp_mst is NULL fixes
it here. This was v3 ported to next-20261211 on top of MST v10.

Happy to test a v4 on this laptop.

Thanks,
Jesse
