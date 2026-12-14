Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287701;
	b=DEyLS2kBre5roD2GQ2SkCMKxQDDhsQdNBV1BK+HRsBDsGJrhR5A8G1v+qiMxlXY3bGJ5
	 I6rLO2szVWhYhOZY20p4pQTWKDoVqGBm4VZfInLv5fmf+wXxkTNFh2WRb/cRMeZC2dv6M
	 OfWBq2AXAXNwy1okLIBapUP3/SdZtyLOnpngANrDAdB64e+R1NNIMX+276Af15/5rD5kX
	 X5mJ+gCbL0yQGwRrarw1D3gRuoXRYqw6+h/JF9juln8qUmmVZCCxVB0Lk5O3va2GswHvJ
	 2tEN41d2fEEDLHBEW8S1EpQQh9rl/YTVqbee9Nv15nH6dEG6kybCazxkFKbnl3Fl5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
	b=q3Emb3g9l5Zi6tG8eZ+VMHOcLkaABoyt+VQ9d1OJUpwaq6BilTo8l1XCLzL2VhfzUUXn
	 yPiNYqb8a0xlYZxJ4G6FDxl2LwNXQxQrLIagZrgfUAmPwWnFYqWFqJPbyN1TSWBc0kPQs
	 XcAOFeLvT3weKvKqG7Pm/OHp84mRM7nRto0bjSR58+NMskI1Dgqlp2TL9rSiX7Dj8X/mx
	 K4Z+F12zs/lmSzPxddibxotXC7JPVhcoWsmBiOhm6pHtp/LVqyvx3LrLPPw9SKr0AdNmB
	 lcg9K7gJjRxsV7PCrqyBD4uGmoQl5iknBh/jJ+cEpb+oUohay4Ua+Zsaib4PwJPRFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU04iSdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVWjffPm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD993606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD993606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU04iSdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVWjffPm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9dpT3172512
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=; b=WU04iSdPGM8wQsvV
	nOjLqR3z0zkHWz+sL2ZvcQf8ZuUDR9f9ckbpt6Fpk9Ik1uXC3ipPlPmAYAqMZHUw
	W3BQArDzzz9PU0aGZjtam/qf4xj+RTTafVxrOIvz+xzNYi5kJIuiAtqLiFoFzvVz
	nzPeO6MQQFejt0QuPBYb9RApDx2cbuc1u6qyob2/3mmurODxGkJAHeKz2Ep02qsA
	DjlKBuULONIYXplVQK8MgTOWa0ywkleE4DHUIGdp30ABKweUdw9s2sMAest9SWCU
	NgVZgcKZVrFMjKIRGqLja77U5BL1V0krTin/v09JWTQsjuLQVD8RSvC9iOz2j41M
	UaIEOw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnub4jc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:34:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so42789eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287698; x=1797892498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=DVWjffPm3XYOnTzNv7PpyL7AHt4QLkjp6/q0JxK76CauN4LxiclkYqYWd07re7uohA
         XpBBf36CPglpqswduHsftkEIX7lSfQtDjMvXp+8/s7AZT6pBIJGWxzvKSEkCVozvtnSb
         o8Dr/O229pIEADVHE2S47zmRurTwpDA400Vd62uRxi1vJTR2gamvBdP/x7JdQmURG78e
         vaSe5MhRTu2kSmtkvz5CWXK0qcauo26GNMSXqDEJTiHFQosstr6ISHQ9wYDJ4ckMT52t
         0wz5zK3D5ULglhG4g06WUczMoCt2+uzD2If3+hij6Ltu4p0jAad3IlZkHhsEi/dBJzPU
         otrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287698; x=1797892498;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=e+kgbSCRI4ffcUdFsHP0VNQA9TJq5RiWABE/mIlKhlplLRPQWkobyHzUIfejXcgVVt
         dR5HI2tvMLhjv2PGRCG+FKR+xVtGKjs0jtax2ClnCGIcj8BzLGPMnVzFRayvwrwzwYxf
         n6lw7xnt6nHNeflzL4CPLYKBGQE5lFXyR6arsiGGSfTxFAu+s8gTQueWLRddQ68dH59h
         4O+GcB5QuK+F/HK7XD1HGzLPGNFGjt/DhV5vQmqWNMO7KjLqmzCVtMGDtfzRdYB0AKDr
         En9AOvQe9WNtSChww9KKuSqUwKeuGhmfb+9Qz8xs194sxeVamVsw7qH7mwOik/+LmlR1
         OH+w==
X-Forwarded-Encrypted: i=1; AL+hErF2RFzX8+1abZZTG2GaiIhrYXOfkLQHJ8VuYTy/EJaBNfF/TTAN6rmWHuxPMa3SP/AHYOfd7TOLmw64wPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1AXXSCnZqslQKWQEg08/L7tn3HJBKugVXLhrpeM8+EGOULh5R
	BBTv9ytCMQXMwY3HVLYqgIG+HKrnpxLLpA9r6jnG/EyidgUIfFv8YNQe06TqR147kAO7V5tcmEM
	Ll8SiiWtZGJypRslJFj589dePs95aI2AMg8FZNwoGmNp6/GCYbmDGNFnB0mD4crN8hX51wT8HC6
	I=
X-Gm-Gg: AZFdTZeuDNiuQBUfz2rQqSwkEkWHNqrBHg7Fg2nOsJZ01k2lO2/h5Ac2p2PuqWIADot
	/kyOi5ZHyuESc1FbnIzxKUJMlND3S1GcsOsZHkI2CmZRKNt++BBTxyq9o00pGVk/W4Blnnp6OKc
	sbq5ak169yBHYo8J/rqnhbsZvfTsP6KIXEd8tA6VVR7RJCUcufTAS7LLdYpt2OsqjlfaMCS+6vw
	mNeiS1BEYdSO+DsjTvpZg1sO4eDfCV5cpIqxTFNp2S/v6CkSsuNf7oseThQV9xMtwD/07lQroP8
	Rmm02xwlAMOVQ41V3J24+AJlPw60MqFKwHcUIR2Yd2P2183Tp6J/1b+PYL25kOyEg52Fa8uZoZU
	JTJVYy6Y7kI65IKUjCtGRta99viNsoJFvCyfKafV8CEpmZrwUiu7we0Go0uxLNYiZkGfJ97ZTp5
	OCsr4eobp1zat1btSZlJoyTC1Z5KK8BxSRfHm10Q==
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772772eec.3.1797287698305;
        Mon, 14 Dec 2026 14:34:58 -0800 (PST)
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772736eec.3.1797287697706;
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm23123674c88.7.2026.12.14.14.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Birk Skyum <birk.skyum@pm.me>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
References: <20261020213505.31624-1-birk.skyum@pm.me>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
Message-Id: <179728769698.2353443.8354700009598576068.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:34:56 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfXxJZoG4n7u71O
 CzzYGj+BnrNVAKqEORnsxAUDTBIXCIcSKzhV9nnyJlB5HirCu+uL+jWqJutdgfW0pnx0aroq+SP
 WCW1/EmHtkwrvlC3WYC6xEW02643pvVFlTL29VUH2SMLTnI4GKEOrbFyAJR7NnTcdB6kLkFFNTQ
 MWTCIPUezoLKM6G+RN442E/rmkENJ6GEREXgLe332an2oI5fSzMub02ccbyZ0f2XvnQn8h3LU5O
 xUNA8OqzihwaGk9diwHHZ8BB2t2A76R77WgwQjF0rXbCZTvPT/mkuKSu9kI+Evp73X+uhA97r9V
 oYL5EoZOUD7/eotzWQ+GTOv7mSNYKzQfoM4G3I5rL8CjIrENHFxxY2aOF4Z10c9xH9dkL9geVdM
 sNzZjabMyEA750XgUFeuROeyUeIZHpE8s9Oxsy1AAAAmfHVVKVtWK/GADST1gqEu4frvfhgpXF9
 6PVUxZJvqWrH2e8BEcQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b206f13 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AvS-BJ-634zMWPtAJKoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: frDTVuf6ixkMIbycZuJGVBYVQJdbSKuU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfXyww3PKSqe2HU
 4bYfAvp0s6aL0eCnRBiiCbDb2e7IJr+xY7RXtU9iPM+uvKCqc7nM6GuQ/KDEA9IhuGVtZDHgGbJ
 yczDfJEw+zmot3GX0hw5VvbMGlxnaLE=
X-Proofpoint-GUID: frDTVuf6ixkMIbycZuJGVBYVQJdbSKuU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089


On Tue, 20 Oct 2026 21:35:09 +0000, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: don't count a vdev restart as a started vdev
      commit: 07bef03ac183424011014ae0186214326d68f415

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

