Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086192;
	b=SXb8m3ILBso08bQj/4dy0s5hI51F2k7tckUBV/taIC1BJk4wgylpFV7gK67Yb9BLeDEQ
	 llpUTymAoEHfMM2OtCLgJs+bUIXKC1YNxv4ssiIOXHEf90jE1WAqJd2uQDd99iRlzZkPp
	 MoxAqjEqvvVVoTKkPrFRiyZ6qYPl+utOV5mY1VzPjdknl/1+elnJEcZg2jm4ocQFF0QhQ
	 byrPVe5+o9amYTQZa/JybeTkhB378sLMW0KEgAPoqaF1TbuRRlQb54+VTBTBz7i0vO79X
	 jEwr2p4Deq/S+WJ1RYEh3FNPdyMxiiTrmEDjPukBAPFZ1Y5iK2Oc5zfJvCxfCPTXYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=;
	b=qxRu1dN5eKqWGyYslHcmSBDPwG8M86ChlJheDWAAts6UiRTy00QxOEzDEkcVTE5IMsrF
	 Jtx43MkFvxI+14W9HhQlc8zj0d2CxTm1JaPruSvp4CkpkJ7x5YeU/KsAqtswz65To3139
	 OG3AsZBXUKQgFlNLGiff+xrDLcFb1vqbYGSicK3kYh6Gl3tx4VFBcMWh/nuuyjGfcXcz1
	 n8xxpUblaqeYiLb8SaeqIjofzU5B8k7EjxTJkmMIvmtlyUtZSXAQR4iVtF6XiMaAEJihG
	 DRXm7oyMBlejBXEmsDVHAvW4tWw2paIjKj6awtmnOU+o0co6pkMlArvefSmKcbivLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYmaZiiW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3ayf36K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ADE606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39ADE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYmaZiiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3ayf36K
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wqjb164642
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 00:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=; b=YYmaZiiWlcVUtbBU
	+KbRc0sEtDIVg2PViAQv4qRC2wISsBzXG/pHN7ANnN5WpDPiH2Bihodkv/hhMhFq
	g5Gxvl9nlNCEwfZ4j4aZF7yp5Bste6iEOtemQHhsIauX8jqtqmSGCMxRtdKI1YuR
	ypE9QIM+NND9Ne2Qgf7ytPBeLd/A1lcTs1jz8z9w0obZoYnARO0Dk0JafxzSRlXs
	JTW5U/1P4EUDAw96xKiH0olvzLrvRqriWv2DHl0noZcNq8fEbT1fGibIfxHYEXOK
	Qyh1r68vmZv88TEZMZuYf5egidqlbQSUMOEkVR82ROEg4QmJnd1Ob3h+v6ChTucQ
	JsTF9w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ufyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:49:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10989885eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086190; x=1796690990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=;
        b=i3ayf36KtO0lERY7X6FGl3cbDo+yBrlHBsW2mVvfOttNrlpGVZzV4/cTXr8jqcVF82
         u9YfvSW8ah0hWgZClt6paiNs6vLBKTbEPFb3iiGIsj7T547rr6Y14NIpx/LjpjhpB7pg
         3BQA/Ps4iNsL3YImGz58it3WQ+wdPkSxQjoAssBHbWO5hhPwyfJSemKlNu3JgLwpVnux
         ThsRkZGyymKJ/Yc78j3q4/EZFCZyWhOh5uucksuoV/a0ZlsBTSXGBSZxabrtuKxpXlf0
         JhMA4e27LeZVcbNTA44AMtxM65vdPVmeH3A6NJGwj6o83/HPSw35uKKS9qoH1bSxi10Q
         ZkPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086190; x=1796690990;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VM1Gfmqse5sbklk7bl5lo2GlyV5Wpe8tYnKrpXFzm3c=;
        b=sZBF/E94WEouLOOFpvQsrjIs+HxXf+cOG9zpa1sza9uVOHtBPmCrDo2mGwIG6G74Ok
         C5Cn1XUpHyVmf7V7ACOaLLmY54NeRCm/A651z5umHLNeG/Lwa+07KDBFSSwJTOCrGzae
         DlOPiYSc0bcfvyI+e0QqyEWBX/z/M1i3r56DVoVCu4Ua9eyFtvJrpXuSnYqjIRrP+xev
         yf+uSkwGes4p+cjp3BY2jx6SJZGhlsXvdklZuALHv4O1rRs4EM/zWTHMXMcAoaCExVmn
         xWwWsyOMWFlFnRayVTdAqrrQmcWkt190RYZQqyqQtJa4sbveDf8qtK11lH0WSaEf3jRe
         BoMg==
X-Forwarded-Encrypted: i=1; AL+hErGYwXIhEbmHS4uJYimYp1GUNT11m0AzBV3+M5FqSoxKh/GX9apaeY6vhRUT3fbfHC9Ml8mDQ7xBSgHhtkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MwJKkbYkH14aqQhVaoYfPCRQ4ejTiUZPoFmhV9MsNjtws/W2o
	EVtODARYPpoRdBHrROgQ8wt+YuKeeUm/H96hEo5Rw11gboRnEmmMifO3CwjPZRXSXZSfCok2qh0
	HCjAeZLrIf1qDI8ZcRpp+WD2NxoCEZ2VdeybQypAc99dwigOYDPoTh4+Ko0La1kk+LuQ=
X-Gm-Gg: AZFdTZf2xz+nZuak2aRcTbohUs76ICMzv2mU5cKsDFH/7mBVZlOUKuYUcwCeqI6+loy
	hI4n1Hktru1AWCAX4hCX1wNziUbBEjNAacNjPHz8+VW+6ioLay6CVcWT+JsNruSnybkPqVz50Pi
	JMEQovaD6hhzBs+H9Be8Wf0GKhA8wfma0Dcj9FersaJf2Nz76b1oZ/FFLoG7RNGIptm7bgycm+N
	BzBBO1XCFBqCFYn223fpUXYTH9zLHprIpyQhxCfP2RvGzv9QG0NGR5uFljMsBnHhuDN28VfoydA
	LGiSongUzC9bVdOgcTDNHlvyqeucZP1rVJja+kUVsQgmTxDyQH2Vzb7nYzzx4ZKX5VcyKzpFGL3
	du+UAhzejz47oF13NDPXXrgTrLupBhmBzuUFukGKSUsQVtTuVGJOXyMPRtqUGiBAwYv6tZSew46
	XdIGfyF23TzfNssSXA3lHjM2KnN9k=
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id 5a478bee46e88-386f8688d11mr10306467eec.8.1796086189897;
        Mon, 30 Nov 2026 16:49:49 -0800 (PST)
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id 5a478bee46e88-386f8688d11mr10306441eec.8.1796086189285;
        Mon, 30 Nov 2026 16:49:49 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96292198eec.7.2026.11.30.16.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:49:48 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124110214.594423-1-yadu.mg@oss.qualcomm.com>
References: <20261124110214.594423-1-yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH] mailmap: add entry for Yadu M G
Message-Id: <179608618848.2256147.10158396227320760308.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:49:48 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: JZ_qfM6tIIHq3gxjZcXGCWMr5VF6L17C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX4XbltarMLzjO
 HjVCd1o4yDTJOPE3DUfGAKqBH64a6YgHAs6fPGxAkYdRszGt+IG7AdCZryfIB4E/P4C+jdtS6U1
 PZxtlhmCgr0EVNR6yljM0USZBg392bE=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e19af cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=74Q-4uMTW7Axe0LwBb8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfXwL3A3gxKf0QN
 yInNhLahL/NjWBTrkSMOQfeythAupfBApdBCGqiKkhpHRdDEF34dz+vMWtyzd1rm6tznePt/pgO
 OGa83OIsepgypZ9zA4hLOdj4laPohwNd5ncsQWHbZoltZHg8+M+3GgjoaJ/HykncRzXwGblAGSB
 XPey2KFY/R8qzgXs/nvmyLIEfWGdb426MPG77edQaYfgtSdpPorOyiHbRorD9CpI+1CZOoITobR
 dmDl4q3fKo3oj9FFKKzQml5pNm1g9TBE4Nq6FZ3rO3e+KH1vB/malAYVzMuiqj3Zh0JqoDb7XE2
 f9MQleuRsmWZwTUsc+tQYhlwlu+24iCZjSCsGMRgnoGrbN+7jL5gGezS0sct+Oq7iV+QynlmZuL
 ksyV448p7l3mE2EysqvWaKwoMvb427EFLpu6gUEb+ptqoNLiHHyqsXAlhBlhJMncjA/K3IcG+uC
 StowAhV73DNsYe5YHzw==
X-Proofpoint-ORIG-GUID: JZ_qfM6tIIHq3gxjZcXGCWMr5VF6L17C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010002


On Tue, 24 Nov 2026 16:32:14 +0530, Yadu M G wrote:
> Map my old quic_ymg@quicinc.com address to my current
> yadu.mg@oss.qualcomm.com address, since the quicinc.com mailbox is
> no longer accessible.

Applied, thanks!

[1/1] mailmap: add entry for Yadu M G
      commit: 25fac35a5c4c6a11347fd318194d630da79999fe

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

