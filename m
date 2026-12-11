Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009098;
	b=And79dD9gR7H3Z/pDMi1px196KfpTpeybkg/1X1StATAmzieg4SOwf1drH2SXRF2k7TH
	 R/Q+bb4AmpLNQGVULDzyyzkbatm+rOuoavOr4AxjJL9kGSDSSmyP61SI0T43kTt1O2rvL
	 VNGFxzY9w/Qg3yJmSB2j2XAz2on54hOy9N9S4H8c82QmCZ7qfmcLioQ/qCaUrbDJbDnn4
	 xF6lV3h0PF4IVLrMTGCCjRl6Kc6b4FutoM4Tefhrq3eqHqNBu+zDkx4x4KuYuFGv39VfY
	 XrhzBNnYTRu2lhl02A3TWPpRRTJGksolK4YisC6wopxqSUxatEwYCfv/+VwzaII+R4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
	b=3H0lGgjsnT1C2x52V6ECIP/sXgT4AJnHPK404+1dSWkVytUPi2LA78SxI3BoOCc7yqFt
	 6XFA1LgXfSHwZVxOhz2+woHClYeAu1lGWM3z+0BUL/WKzfOGgJBFmuTZzfm7k/1tyWJjt
	 sTLFEaZxQBaWEGpwiUWgSG8e1yWatj3TFF7ohtspRQ1iK1vnIFR6Az0ZOEM4p7gCj2cpD
	 b8fzkdHNZZLZahdHUKgfaPQimpAN9WRB7mbbcT/BUnfxIZ1x5Dv7c0GwTYSium/ePngPw
	 Uib5c+zcsWqDKrAX7PYNW6s5ut2aN3h1OB3fpGYIUlwatJ6TJLgn9OPP9f1zLhB1bxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G7f/OxZQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQtkAmcc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B152606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B152606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G7f/OxZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQtkAmcc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuQ3a1221030
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=; b=G7f/OxZQRlcN6voI
	Dle2momRdeJzhumMtSvNrMIvEcO6PdadXTFp2Hffq1uIVrqNbNjAe6ntpP5NVS/r
	2y2saCZCKJqTjo13o4bLhovl2wM2hFHqE0mDkTg1KFndOidipJ673M68zmmNGKHX
	dCRy4qCqopjwU70MDzcrdChBMTQX/dWm7ZNMRvkmaH0md4uTg4FsMj+9zFaVfz+w
	gkFqNu7mzo4+mxJJaknpEvFlwYXVLN0H2uMa+pH+6eUJ1xYcMRxIIimAyrkI92gR
	r+UGlIE+Cpyk5w8kQNUnc4NljOTte2qT774TByV2Qf6n4MkCik6zEWZb5RXAOcyw
	4yFXwQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8je5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:11:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so111233c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797009097; x=1797613897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
        b=EQtkAmccIX7A6uh3/2Vzb8GwDlXr1aleKc9bzggnI6y+x4vWR5M2PllXKk+HHA0P+i
         KlG/nLXNVd5A2zl1bTWa6fsLgFB5Ti8QCerIAeRrPbCsR22Ulp0TyQmyWoBmHYKp5IE4
         XH+3klVlVM6BhLyVDsMDktXh/SkEPqPiTnTKCobWritV1mYTpjNZ1A0Zd8+pJL4gt+5x
         vqefpgiXmqAXf7U6dZ2WgShMyVnWk8cyfnsnUBUF0Gpnp2f1EV7/dU64WWH0SfK1E+6O
         Lbwzv5JJGSOuJWbJ9Tde5Uu+etO0TKFnS8CzTk8047opaJYy+adftahfN+NZYtBGQmg1
         XhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009097; x=1797613897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
        b=m7iipaFWL8HEaQjEIhgLXw6mZGQwUyPfIFqqUKaEUtKFZGscsxCYoZReiVZcc1JYsX
         9RCprxO8Bzy6eIgs89yG/VBwR1Fm+HGNzjERSQ4Q8nBOsBR+9r11J2cCO5zGyLL5Dm9f
         tGLVMrzxeUNT4/JIQBkl+lg/LUxYn2MqDYVUTemNMPajv8d2PtqCf1zl3+uTzWMfPbKP
         /Bv06udDij4F5deYWB6nut6ysiy1g4m4/p8ZuS8jAWdkXm2/1JsQm7rA2nEjsDMELPiW
         CedpG0+8nNcdpqrajpqUZPlILTChG2osLse54YenVx9IVCmWdYdaZs1RGNmwRlPoMHiT
         sstw==
X-Forwarded-Encrypted: i=1; AL+hErHw5tr5tYr2KveSYZ/YIjT73o3ADW2uRjCQntbGdIK+dI28i/sYSmOguopNijWWmEUj0SrCH4AMuDoQ49I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L/BCYfQz2HFTk76I1qB2ino+EjOC4rGJG8BQH1UdS03g+e7AU
	G5RwXZ5J5FjP0eBOrLOHOVW0ZEi314EXHrHWIsyC9IN+9OxzGM1qECQwTnZ2XGq0yacayIlWkXm
	/0NFO8opCJhtS3LmrtzKdmsb6hdc+KtDPa9zzFL/XIJ/MWx8LyjmoH5wK4GNTzKHW11Y=
X-Gm-Gg: AZFdTZdGBQhAZWa7YIHc0Uw/4dDSqe6xw7OCEC71ozV93jn24QizHOi0w51RIDjT37R
	yp2VcW4hZ9cKntUkBG9JFRHyMPLQ4ujK48fuH4i+W0kYnTBdARZG9L6frhNS4ah+ykFRRt6AYsD
	wq7KYJuxcbAYNWmNh9U1FppYbWM8H/NcWT0SU9OKFmL88rsLwhMySyOoYHxDg+qtMxGVlQfSE8I
	9zKt3Df5sJoEGgCE+k98Cd22Ic7ma7AAiwGkekWWbyzRgrFxckA+iWU1X+WqgfbAhpxVXGt6WbK
	CoibutREFdLIdz2QOjwpLyXBE9Lc0qCEl/Twcq2JIgI7s6/UmoJn5XiTQPC5iv/osdb51cwJVkI
	FTDa0ft2QqL9kdiu8oZ+KcXx1CdbxVSXaQEh+jn0YiZ7/iEf5TnBQIt/l33/F1St6chdryKfebO
	hox14mxK6TbdJffRWNqe2xibY=
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1554451c88.20.1797009096558;
        Fri, 11 Dec 2026 09:11:36 -0800 (PST)
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1554428c88.20.1797009095879;
        Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7740686c88.1.2026.12.11.09.11.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Message-ID: <0c0d7ad6-4c3c-4948-a62e-256de578490e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:11:33 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: Hold bo->lock when checking bo->sliced and
 bo->dbc in qaic_wait_bo_ioctl()
To: Bilal Hashim <AeeSec@126.com>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
        Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
 <20261129065740.864-2-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-2-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfXy9HgZdROpmH2
 f1JKHzxE9OwvzrTiTaf3YUxle8H7T7CGSkJeBvEP5U6DwaC2faN5Fvp3/lFBScQj7CKWyoGORdz
 Xj+bSQ63E5cd8sXowrYlp8Boq6xGJztg1rExPKnw0vSI4WoLSDniFjyPrJaIxIscBEV8RL+qNSr
 7TOTMgFDlmEPCWJhWT3lhErMARw2n2mMfIdrZ3fqXapxCDlUOQR2Q2wnFT/YMtdHTMv+X+al+LK
 b6C3SwlzmGxTUQvljb2Kuo67DEPNN/8RvV4ErmGUqRPZg4YIJT93WWgzLPse6iPnLCFmiqDZsTW
 Nh40mLVwnyyZDeU7JzajrQex8NJv/AhIn/lqm/Vmj91tvZrLXWVv6ggC4Yn31qRBrSCh0P353F9
 Bz2v0+lnLyA4Bu9OMY1Ez5aJ2iVrOxyjPCySWoE+Z9I7ZF0m6iF3XFjnFomU29ssKcJ/yU102tN
 GnPIBwU+ls+UYSTugsw==
X-Proofpoint-ORIG-GUID: SlbbojXVXouBPr8DTlWPUd4q_WyVCZFQ
X-Proofpoint-GUID: SlbbojXVXouBPr8DTlWPUd4q_WyVCZFQ
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c2ec9 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gnbuhwpKAAAA:8 a=aY__0ttBSFHCryHMLf8A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX1hghrYzeoBDd
 /23lqbPeGC+WSsBebC2S9LCmuKWZKmK1B5FQw3abXoyiOYNwPVDAnTARsGyaW7r5WS6wbQjGotv
 2iWYA7+35YvOJmDjg/kni5+wsC//PdY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110068

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> In `qaic_wait_bo_ioctl()`, `bo->sliced` and `bo->dbc->id` are read
> without holding `bo->lock`.
> 
> Concurrently, `qaic_detach_slice_bo_ioctl()` calls `detach_slice_bo()`,
> which invokes `qaic_unprepare_bo()` (setting `bo->dbc = NULL`) before
> `qaic_init_bo(bo, true)` clears `bo->sliced = false`. A thread in
> `qaic_wait_bo_ioctl()` can observe `bo->sliced == true` and then
> dereference `bo->dbc->id` after `bo->dbc` has been cleared to `NULL`,
> triggering a NULL pointer dereference.
> 
> Look up the GEM object and validate `bo->sliced` and `bo->dbc->id` under
> `bo->lock` before acquiring `dbc->ch_lock` (preserving lock ordering
> with `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()`),
> then release `bo->lock` before sleeping in
> `wait_for_completion_interruptible_timeout()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I'm puzzled by moving the code around, which I guess is related to your 
comment about lock ordering.  However looking at the locks, that does 
not seem to be a concern here.  I feel like some explanation is missing.

-Jeff
