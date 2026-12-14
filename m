Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253627;
	b=0tnMZGVYpfT9NNL3vPEkpdKVnCetxBFD4pEONVFyxtd1AFTaOTdmziJYgBKQTreHx68k
	 ZSzMc6lHvLkjA/I8cnN4Dk1xsUMiuNG80yAmt+Jm+vr1UU/fHbH0ifOMgKv2uvXoOqbr9
	 YUqtcwmKscNpk7ycmU8mkYayad1QbdwcesWLK6/WY4ZFed4B2q9iYleQB+8tdB0cTWt0g
	 7igoJhzHkVepBrBaZV8x5P2DqC7/EAXVvVSjMsAl9coNLzJSX/z69nGKrWKiGOYdS1SbP
	 AZsT12HywZaOLfwfNZQLr866X3RABaM1v9wKUSqO6qHqCb0jKO1pMl+AIhscyFPLjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
	b=IvczkgmJFE/L0RfACOFuRSznzJsj4UihsKu1RLTMA1VLDLxYdDTGVPTM+AA37OLvOT4Y
	 GZSeMJbheG/Asjg7wjfFDiZ3WBrl6A6ac3NAXUE4lyqmNlIKzn/YV7cLyUeYffiWEj0MO
	 +72wZ9UQJuWvSrHyMssVj5O6PDboPjIMPb+Xw8MY/EDDypvIPNQ1imydoi+IjuK6KAa0Y
	 vEb5s0Ll23huvciSXwwoeabOfkSrluT+vzUje0RGX99whc5UMo57kv8qwR3asW/z1rTPN
	 lRK9Ldn/Myv06l9KZ6S3GlO2Kmg/ttfHI3wrRBHtOlEuNhoiCHUuul8Wqqt/mx+96Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CfMcupzF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85A1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CfMcupzF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEFY1586977
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:07:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9fud7WKectelakvgHmg4Y15v
	qhiVmsABQKHoJu5yc9Q=; b=oLgASlHBOi7VmUjm/zk6z4Mz7SyXp3ku0eDwrczW
	G57UVTcsEbO9G9bUmPkFSFLEhmfLMb1gzAWsWapZdPsqmqsQeg5MXQxCfLyFVBnn
	wyMqEbpPjHSv5QD76pOjGvZMYiIW3tKLtgkjug0uU+luejb/dUNaBMfO5fOsaQar
	/QyP0vmGd+XEW5dZXVWaUffXSQFuk5lUD3Buy0rkbrw0lJ52KhZc7mK6aUkiph5B
	8l6vvEtdImXkL5mxt5oYKOR2FL3Qzg9hyOknHUFfOCrTKiiD9TPboKY3sNynK3ke
	zlpOe6hkOnrl1lnHhWvjMnz828tyrB7GhZoUYpR17QKJQw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988na0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:07:05 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0d978e4faso54864717b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253625; x=1797858425; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=CfMcupzFRYyzSBStQvxlkS63Dxr/KaSLtb4ZyshlZghSkl917OUdDW/qdgkvOpT2Vp
         7rEXSjtk/JIf+2l3hq6MhsixmVfZYGDt1vsP20zERg0YD7eh9jFSdcD1fMLB2C5bkQ3X
         s1uMWo3MhhZ81K+O37syYRk5r6HDO0XQaudbzGFGzDmzHAHJE2PdBnUjxl0Qkv5Pt694
         pcWTWWNizFT73k4WycmcBfE4SeZFIx0Sl8xsG85Pq2LoWi0q0WGDcT0RRR6e2OamyoZc
         TjkKXdMT+YKLF4YPOT+8WmCAy3Ul79bekeisArV5gk+5WgY+DZZrKgjXrWHy3QrVFZ+J
         A+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253625; x=1797858425;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=gVgJZMsTffBJVqSfhuZ1K0qLdGxdFt7IF5vnYAGkpKtKVAjNeblTkoh318GhucW6uR
         ETooZl1Y0NdSw8fEPq4Lwnbh6FPdjFtVSz4Zr9VzvMLZL4MOxgdV100E+zqHSCpX0/11
         HueTpsIaUtbivQ0xdD4JhYNugFVuanquEN0L4EXVk12fvJg01k1aqY6wuzySV3r4A3iG
         kEVVVvQt/QFdqLDmJpSY4GEMnwMtqS7+8lotyia0IALnZr33V09vdHKVninX1KdvbwIu
         25k5uoDD5640FI3ukhdqMyzV/S0D6kcewfKug5KmPVuw/RCukitq1GpmtMiYW7K0eHhk
         +7JQ==
X-Forwarded-Encrypted: i=1; AL+hErHrLViGVZpkwI8JXLy5xIcNsAEHst6BcExKX/UWRWh7dsAKiNWd1aRm8OZVBwj9ty2P7nk13JTiPTxFnaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Tsf1HZNhGaNulXDDfUkZUnOC4mNJ9XWZpekHCbxA9rUQ3Dxi
	li0lOEMWku1LVlTF7uhG0C7fRKf2EEJSUGQsKqmTU1eSSOAk9aFk2nHfqrL9w0HNhJMZC2HJiVb
	CP0j/5HXZEHyg08SSvtfbpttu5+Fv7kJLOBdXDcKYho3jkMB4DEgXxMEl9aRfWQovCV4eUNYk96
	A=
X-Gm-Gg: AZFdTZcSBIchafHmKuUPC95oLNsyLZJlEwyUvj1ktWrpXl5yILRNciO4xak9O3kaVZU
	Wv5BsvyzMTTm66ygl2IX8bEdqWEY37dYZVjxSY5E+mKJbbfFl9gELAe+ie2sWKroUm/ftShTsUA
	exz31xhJ9PwNmhRnKrHvJ205uySJMnE9hMCabncvrHvJeSXnRhrDe/ANJRhidC3NmdVA/5ymtOH
	czkmioYBv6H37vYKM9pvSaiLN1azhrepvjn/QRGBCFVABO2DsDI2q3WxPNS5K+i/8klCKUBE/3s
	+nXf7OxG5oTuQcNrf38lxM5ia22w0LHs68mJdTVflXZVhNEyKU8qg7widKb99o3MvLanIVf05Fo
	O1jzba+VPmSWdZWsdNKTL9KMP9EcNlxjSjO1rznroVFzkMs0pVpDsYoPzJVZFi/94RQnrfqwM
X-Received: by 2002:a05:690c:97:b0:8b4:c1ef:79d2 with SMTP id 00721157ae682-8b772714004mr33478147b3.40.1797253624911;
        Mon, 14 Dec 2026 05:07:04 -0800 (PST)
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id d75a77b69052e-55ea9d8b8e8mr131857981cf.42.1797253219097;
        Mon, 14 Dec 2026 05:00:19 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm257807075e9.2.2026.12.14.05.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:00:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:00:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
Message-ID: <jcdexxbiz5ezdto2u4javgewpm7yus7gukyam3wivuic63qga2@pnef23ebte5n>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe9fa cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=CjuIK1q_8ugA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: I0G7vWYU7977JjzZq6rw4q08ZSpGYIYb
X-Proofpoint-ORIG-GUID: I0G7vWYU7977JjzZq6rw4q08ZSpGYIYb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzgjbmNt0ZaMC
 LVbamDkEXHw9VQa+OrQjWydKbOCmA8sFiW5w12s/LFJH1GHW/bNm4KGr1IfQQQpF7mNb7exP3cp
 r7l9LMwTqpi58ZZSWN+n5ZKs2OwfZs7jngpgPcWzXjBAi1sVqOVBH/092WQ01YnuEEmPjr7ssKN
 zFsM0kxtvYKy+ZO3K/Y1+BL4guJNswq4+K7szrAToH+PN9zc8uYt3N/jf/kIm+CJPvBWZVd/vwy
 Hr6VHKn2S/ZQVzVBfHuJqR0j0hKRYi3HZ/FhP3SG/Juoow9ZizEYz08OdfKa8RdK1gyzpAXC8FJ
 suGJZ7WZ1Hx50jCRGv9i9et/Gqf56SkuQLASNPlV+ehIqBLixU0yhyci9nOOtOCTTkmVl4fyYE+
 +7uZ3Tnw4LLj4Buo/irzU1+/XO1fpGKptcoXFmtXegVRnDcOiaJdLTKzELTfJRG7i6XZ4sSY4Ll
 rqtwd5oWr/PXApZqPNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX9WtKSYKrVt1L
 Q7In4nr57ZKBbZwQMqTR2BBiTa+8vifetUmgSk/yPXP2vT4aHC7sJdsSBouSkfUkYbULqGKKJ+K
 K11xUBV5OuGJ4g4+2gdcSuR1Znl22vs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

On 26-12-14 15:17:07, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
