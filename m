Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117472;
	b=b9rdFcmKpdNYTDuIjpb1It9wgQY5HZfx2lItbCl6wU2ZjU6m5Yu2gysaaCGW8YMjUPGj
	 cMXC0tmamzl056sp1f3NIfBwErEhl0qq04/nbjOXatFnHQ1qXo5bxpmt2MBO9rLzV688y
	 AsdKbSTIu+4Ovyex58+Sh+PD6gf+Tq7fFQ3uZRRiz/bTKhQjTCpZ1OdpbYNCYjM4MvAUq
	 vDCep+Ya/t455iN66tTEAdLCekzjQRUMxgoAJFTQQVAuc8gKzvewpOfAwvq1ZJqijPf3q
	 PQOxcsXeSaHCI1yNu1v/fVnep0HVljBUCbUpq6OT3emmi7gLrEBVRGn+AZQ6noZ738A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
	b=e4K/1nw+b4UBCDwqppiS5RQN9J1790FyRGc8PnsLu9E5x2Ob3QE5DzNHPzjUMMBmbe73
	 noK4zIZXDr7x9X3630ycFBR/Gz1dBgj/DK8cV2zHkiq1kzKWZv0OVM541sjux9zneNnfq
	 AwVOj5Rd5YU+Mxhb4xTG4iXoFf/YZKgvEZzow1dU4hAPt54xduZknXSS13jeFXeGNOwZe
	 NCY00xiuEQ8z6XYV13HxibkxGGW2iHxd727hypuJUC+oPiC3Db7LskV5nHXSChNqbLu6r
	 q5ciU7o1qx0RuQM4+6PSU9keC2cXTTC/+Ye8i64AAabOcLxZNgSe8OBbYA1qbhv/qZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbux4Vae;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19023606A339
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19023606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbux4Vae
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaKbJ3859597
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=; b=DPL5Jyme1Fn4LCk6
	dG6QvV+aYd0hFAqRw9lE9PXDKX4CYVn0A7HrmLigVxCgfxEL5Ug2+5YOGvHmrZpM
	3Pn5oXXbWhLa2k51rxX3xZEkPA16VK7AYiYXw+UDF3xN66qhE2YW5Prys1Yks/sq
	uC7ceK8SGh0WuGlXwr3UwoBVxRhFKUPNtpi6pW0r3yiSMuly5mDRdqWAaUvZGuzP
	WcQ7kSai8nobmEMSh9ENnar4n8YRJw1A5wbSGToiIOUjHiGNI9wdwFaJCH085G6N
	vElTZ/r2+zwtCKKTZH34/Z5ebkTChhLp9jRx2pKEjWmSTQU09cVnfgr6Fa9YRYFv
	jRKu8Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:50 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso50365201cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117470; x=1797722270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=gbux4VaeXx0WZFEXXVsSl2OX9KZpcL34q1hkICGdrpe4huFA8yGhcJoMmiRjBJFM4Q
         370h6nMVgzmDTI5NASlE8OQOsKRw/ecZxfsR/OAYGgRNVKlINgdmbMEOwqChrgM0F0UF
         sroiuQFeSMKFBV6E3+jhwLteqYLeJV73xvdcCMSM6JeWivhR0rXYqmg0gIo2YFa3dKQ9
         YDcZevoemDd7O4ydy7KWVtR3+Oe6rHnvNeon9vRYL799tdS8nl5Yyc3bXENm2aTFTUyr
         IjuOKfLo/4VS6ePYIGzKjc/WNaPHEZ9WoApzU+h1Fs1an9pyc95G9ltSomF9EqnrKEFs
         bYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117470; x=1797722270;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=VwxMGSYAyCqbvdRR4eLOusdX4C+0Ou4ehkV2PT5nHvuN8uQ7/GTIDg0oOX8MQm6r3O
         gWDzoB6bke7chaEVvv6jq2lBj0c/H3TkgOuGzFjpS9Z22pF8WjSvw94sm5RBVu69EzGs
         Q3UnGZj95dYmA4p/qoVIFLUv+rPySy6TqDuz28qwlIxNj+i1vc5sR2WOKBBHUegSRuaW
         1GF1nUCqERMTkJEV9LtB4ZKiWBZVOOx+yuVNdG9/01LXyMbsFM7yinhHKIciykAb2WDA
         S7jraGruTpTuPrqBUkXVJUYMADAMI5oKAtwobBFTk1mChdsgd67ms5TxEr4q4PD6kApf
         WnmA==
X-Forwarded-Encrypted: i=1; AL+hErEqExuxy+JM2R/urjEHawUNNjmlo8CvsljQUCPLVyXrhNwLFiCAA/e39UraXxWNOFBIeQAq92yXlW+CctQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dsqQ+vEcI8LV5LIa7HUq3TND4vUHNOe6J4JUBJhv61AQuVNai
	g5i5qxEa4kAJ80dVWQkVruqhF7O30oFyD88+pORvzRFi+nK2uOdrCtF8UPn0B2E7pF48ZmpVFEf
	1RaG3uNH+NICsi6x3Oljpsmk/dssc58Urt8Jbju4Mur2tyFRallCrzICZ4zhjGdMFMWk=
X-Gm-Gg: AZFdTZdVD6S9FC6V9Ytv7R7qO4KvqEKRMbFkPyFKaeG8fuZxAhuSWTWsAmEMwsoBYtp
	8o5xT27aPVhNGjjyOAg1yKP3lFbwAlAjuswVqIn56HCYU2/rISAk53VpZaltRVCVCohUt49KA/A
	QtY+4or2RdzEAeztjEwnYTSqvDr49xT9rax9XlcgwRd38mWEfBMwn9xnXeJWgv9EUToTJwRN+jd
	+AEnSiPmc3Vl2kJKpJFYrzs0oCgReWZTl4+lboFPbp5Gr76n3wbbOLNA2BAoCB4jIWc0oMaqoEq
	QBAyN0Wx2aMfufIOTAUTU6xbonpYcv6O8a1agYsWCgR1ORffW5ReI8iv9pOWwRkKV6Gd47NeGuj
	jtqTcuKG2aeRcw5yGMGNmJNzlaIj7XWbIXNDuNNssp03Jmn9x6NN5CxXmwkIx2QOuE1g8Zn6+4Y
	gY/TrjI/J7gzDm/5f7vBuzHA5xcsl8hP6w5Cz38ol0jErC8W2UsG4mNROWPs7OkA==
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36938251cf.29.1797117470347;
        Sat, 12 Dec 2026 15:17:50 -0800 (PST)
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36937891cf.29.1797117469896;
        Sat, 12 Dec 2026 15:17:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, Ian Rogers <irogers@google.com>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
Date: Sun, 13 Dec 2026 01:17:30 +0200
Message-ID: <179711279311.3092400.3395876463746444886.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+3UtM8OxZoTc
 HFwzylZSTaB4Ueb8MyJHTmF1kY0RpOpwdkXFEDXFj4GBeJn+IFae7Sk6QBuf4DuYZT9Zg3218eF
 JhCBp/u6x8eX8eBghS3nD5m69jqqVZ5fM4Yn2z6B/LJxtwJct4FtYcEqSErFEZXfjgiH+GvyQvx
 2CtReQlueJIVON7H5u2MswSeyYo3Wawx+2wGm4ykN/qswWfMPQz/iRxV7H9D18EPq8/eNbYv8mY
 1slPdHoRfEN2MUOTeqlMHBaxeyjn/mGFuMu0AqP/g+XmZu1XHKsjdoRVeftZCBGja8H8q4CiN1D
 WGN7rzRju8po1U3B4i3Bf5VwzjkZUIQ5FFFhIZ+HG/zkLv7CFDydyhkmcWCgl+sKyhjWriuQtxb
 mSTXb/p/EyX5NhYNRE2k7ZHFbFvxEWosDGCPne3HEYkYFZBpWYm9xHasd6koHUOCg0PLw0pn0+I
 seT5fJqLiN+0E1dOHMw==
X-Proofpoint-ORIG-GUID: oCCgz31FuuXSuEZIMRpVsHr-LU9fVTVz
X-Proofpoint-GUID: oCCgz31FuuXSuEZIMRpVsHr-LU9fVTVz
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd61e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=5VMRfbxfa0H7OFmhf6oA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX51S8Cc5+/Hyo
 u5cazHIDOZp8vTTX8fQZIAt/f5ODTC1CrgsgIabr5tlcpm+gNJ6AARkZeVDVF9a3M3m83kK+srT
 XGKi2VUgm9GMPzwOyUvalObIECBNLJo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
> 
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
      https://gitlab.freedesktop.org/lumag/msm/-/commit/6535de6c31bc

Best regards,
-- 
With best wishes
Dmitry


