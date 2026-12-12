Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117483;
	b=xhtJTBRw55JPO7RuV72bKPtBN37ggCxbS98CgGUoblTkc0mNVkwG826UcMGArfwkc7Yc
	 MAmX4564zaYi8hhRkMhRpU0SQmenoTSC/kZ75yIFZZ5QHftDG4ZGklkgtTvJRSoB9uiV8
	 OTWwbmukcQGnhOfyDMVyyRMCQe1+Ocn/xj9MQyax3BPCMbhsLW3YWLmSPiCujRD+8BaQ1
	 Y3/SzmbADBUA3xJCDL/5vxnQEpbLXlDbip7DCiQBj3a3Ch3CKRmRItX2xEFZ6nVpDqPVh
	 s6O1CgLAKaOJhw6tI5VivwLXS8QgQ9avjZyfH4Y7R3GZ8wL5wEU1BUES3+IHpmpT9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
	b=zij9vy9pcSUKXQYVI+o4c+PFyyZEz+ZCX9n956MBQ9zWQZeE1CI33lCLXTKL4bPrmGq4
	 tajIBEMj/ADEJaSbhhEV3A3+hwKEyzEKLYuRuaW6zPeiiwsiB0GVYFUUKCmJIuW9TKdJh
	 i2WtBfuj74o9UZ63lmD0r4K0LvzZAztNSsapLfX+Gh0XU9KGfu73mO+BfE+j0FV/gGqve
	 FLak7W2UtYMkz9nIw5u4ktNyCVqx+6zDUVealO0MAlmKHbKbA6Cb0k5IufksXgy/S3CfY
	 aeZsNoxnIFVsTXsodh4jvmzCi8adpcn2eN2AuHcomrVmh8hEIv8G001XVY8zis+7Xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174CC606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaYtv3101278
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=; b=oGBfljWojLC2ScO5
	JSF5mFUJtDV1S2DuYwnXkLZ8q+oftCHCGt71Mi4m8DB5eI0VKvFDzkWbuuUuytpp
	fNimjyti2Dxyl9X8ag0UYdsEO918bGrzooKOrngJ2/ICTO4JZTwIatkGxp9J6X0z
	ytHEmPEK2g9tyAmN32821cjKoRvDMIpc4HEpvXadDKp2RLtKDFVmnxcZr99kMkco
	isYMvfy1gj8hTL6O/16s+cvO5GZ3L9gy/sU7R/w3TdJw64wzjGC/PjJVUo616jur
	qx+Ks0XM0KkZsJ2YEgxYM+EWsPIWNjqBiAsV1S24uU6i0C5m7tkHLyCX2Z0KbWFw
	gMVTZA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsmsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53639e47be2so40144121cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117481; x=1797722281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=Tg8sD9aOWlKOfoeuAymeHReZO2mXPcZMQXhY9LE6zJn2L3MPuLorplGa6VAGimplTc
         mbBqm+kK+jQ9vfd1yTa2P6BppbQX7lpJ2RnfJCGRxnwcyo3x+2uTXIZdXmUU6P+eD5GX
         uFy9iwXn40YqvPoI+QiJ41DH7OcJMrhCktRft1qYuhNSaUk3mQWOXi1IydALsllFIZKt
         57msG8mCPu4OU4c2kXQkoc+vfstBg9i7/7pIEU2IAZbDxrYBNndt4kJtrnBsE46V/6aq
         lFgXThdr9OnTCYD9f/lqMK0khOH1BPNVAuLOyGEf/kOrmWy9bWe4wPqfUBB5hIGTB4W8
         6xyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117481; x=1797722281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=oDdKqYBkESD0WiVm7iRa1lrcHYPqYNCV5E53J0wUTl8xm9j8J842Jzv1u3FPjHQ5Lu
         UkA/OhEPYMk1c1zAZaVDs5oXPIMupd2gjA7xdNtf3leH7h37KQJUle9YtBkN5l/rWG9O
         ZtR0SDNLFcCDP24PSZRXUfLsznnjTzhtgQlFZYACAQhT2RB8+F0DKZxBmL6iWD7ympbS
         j+gKR61BjiZv6H3vrUGk1/LK6I7gHghQxsOgfyrpSO1aS1RnwfvqGmLTGs2+pZkRba0+
         HQy/rTXF7PtkrzfOE84p3pPR9tavLqHEbtVDlFwIL/v2fTUSBibO+uELijoANtTLzIaQ
         3PlQ==
X-Forwarded-Encrypted: i=1; AL+hErEr//1/KffrwZqvpLm5zcEydT46PakqGnJ8bZL25cUXHnheOIGGquOqss4JjeAkrTNfNF0WQmI+f2wMoCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JGY17sFz0dL9XhKiCibeCiijLdwrTGKpgqZBeVnlCHG5cH2O/
	DbN/YHGnGz790h3s1Vf8UieKwoulExmmD5+r1JydX4sVjS6XlDBXee6OGGgqb7ilN0C4rymB9zX
	kRmMsvBp3pLPU+WVW9mYLbCGMZqmOuQpqs2bTq+n4UVQm8YAoWDaBgL+873W5YN2y9so=
X-Gm-Gg: AZFdTZea1lImEFfW/OSCdNFTOh7SO63hEDBsCoIMuN/LlkO0gE8wFumnTujry3SeJQk
	QIOUhbvMarloOPGTsXeQKiBVonUfNG2g9GHV/N8IuhAcrhnvJoLgaIhjjjMzRVwJMe91IeludSE
	TA5xFFF0H5TghciV/6n5NDqHmtWUrVCCqTPB0qWqAbz/SvLUJnV5dfGFnBqNJO2uEqKsYfOKhJq
	Zx5FVXLKBPnPGYwbPA0jmUVHo9JpZGAXTegUVVZuhADDkOCLObEQ02oLrhCq6UNd1PePDahWRfW
	/riqqzeV4elTbb8JLzsk8stk1w0TdSjGwtm4U6K8CAFTbtQwWK8rlqMnXHAPOg12n7bYea9mIk7
	ns9gblhnqXQJ+R68Vsdqpq0S8OBnANYRr8LzkxjJfrEbMdWVud18pbP6crjkNwR1JXFuCvM4Z9C
	9PxpnrF8B+oWDvgrjVCA0s4UoqtjOkLXPUm96TzOSzZtMtAhEcczVVJ3S9WXIGcw==
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39639161cf.62.1797117481433;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39638811cf.62.1797117481046;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
Date: Sun, 13 Dec 2026 01:17:34 +0200
Message-ID: <179711279329.3092400.9643971607529594842.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7KBSgh1t/baY
 Xv149P0/mAfpYaV4L/U3OdCem2VcAq+DTtbwrRWqupiEatsB+nf/tQO77Y3qrtdamJndEMm2JCD
 4baicNxPEbKFUoNZ5JvIhuko390BKTlJ2SsriNpg4tDBhwrkjIgbQtaXrXFmOw1veEt9RgUEqHj
 n+tK56IvxGI3UdxxDbLPmdLhLeS0XnA1EwW6uNqFkSMGGtuuZlYmYrG0TxFSgwZ1VchiuQQWS5G
 bw9bLFHWbsoLJMPRf3+2n6h1NyKg8KNGh1X4klbA7imcpXpmVshloqpn+OcX3TqZybHOFtnNVZX
 Rmz8ky6dKzRp6ZlIBR+vJV9S1pOD0BHxkUxaOZ4KXkYhCu8DOV3H67OtmTBvgl9fhh6X8yvxbMu
 cBJxRtBsPqampXajzOu91Arr9OJw9rOETw8PywLeBfDXZHhvrR3wJGPfakd6SHv765tAFFIzyOw
 gbFnpY0cnef1tXaWHfA==
X-Proofpoint-GUID: dBRNanD9CsY3MMKGc5OXGKTb_5FLG2eb
X-Proofpoint-ORIG-GUID: dBRNanD9CsY3MMKGc5OXGKTb_5FLG2eb
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd62a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=bW1_1zE_pmlXNi5yVFYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7Jlb0di85tnR
 GfuusG672zChn8TnJI2OJkgGNeBuqwS/cVBGx/nAUkz3bShnRqOIctisUpZiJlDDZqAw0hotjWC
 Ff8p9K2xtGLJBGE29Oq7KudYG4qjX1U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 10 Nov 2026 14:02:56 +0100, Krzysztof Kozlowski wrote:
> Emails to Mahadevan bounce permanently (error 550), so change the
> maintainer to DRM MSM maintainers (Dmitry Baryshkov and Rob Clark).

Applied to msm-next, thanks!

[1/1] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2cec38f5382a

Best regards,
-- 
With best wishes
Dmitry


