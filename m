Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259768;
	b=gzexQUOkXP6QnT4vydqUWuzZXwknQS712jCNQosTUcpH8nnlmx8XlN4VeORkUgXI5QuR
	 +3lUS7AtjZKNe+zFEzoBP07H8gIDmNYfgkz3c0rWs+O2EmyGI/SoQPiHO612/TaZhATww
	 +I90YmOGBsa/tzZAaiy+epnvg4pegRtdIBMFaKMzirEq+MTuSLbP0X6dUZYb64h8+b2tZ
	 lUPy1iJZ6L82N0mfZtx516gq+QiWn3i8BskWK69EJ/7tHNA381y80wOqtKMzw+N8MkXgb
	 NosC+V+fn/SHqAcdBVf8rl9vkvoeEm01TiRhjRWkp9OmQgVmyMUHSEpgOAP1/o+NGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
	b=R4BEvFU0A8LI2BzQK42RH+RihUvL+rccZkveRfeyOzNyhZBsqPGE/mDQuPUiykpuYXgC
	 Wa63JPZVYoJ7T/g05nJrcOw6fDlumfFLGqzp2oUBXc3UlvX8yBFwDXuuhArJnNRDuwe4r
	 jqwldIXW9QYA3tC6eXa/UU2oR05FImkon2f3lLKNPZP19IFWG4wDX4G4byfY5589JC8ZB
	 THnYx3bx9qo9j7+sR4v5lnaerdY0q7D5wOr26+kFZmJrHdSGgYQspbihd59u5TZTrbRI2
	 6azpteFRDssYjeUO7leTSujpbIIWvTmb2JA6KTRXtzkIgVuKxhLhJZWt4xjkzrA2r3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CB760712D5
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CB760712D5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkdnF2298554
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=; b=FWWloCuxCWAw6+wx
	nNku2kbbfbcoA2pFLY5xZKv+VK6Pzjc0oBCzPs9fY8vDaKOx54OwpDOghYg16O4W
	IW1nY1lktgEibM7sNt+UIy90aS2lGYp5H8XzD4hxbU+2do4CrFuUzf9CoNuYD4jW
	XCuBeBSwRRUIt4aZupUVk1mpXGZlWSxoHf5YhEVA8i1/jtwiPEqQ4ZHLtOiEp+b8
	zAMtJQS7g/cUhtrHHDk9RJHq8tANQYplSvpqkq4ggHD2JYU4YO9Hsc7YzAJ/z/Q0
	YO1K7T4udydIQc5/IFVVnmZnKTDK4CEERvYvxVQPgmsXoOsflMkFfF8hyGrxnRmd
	iNPBOA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu96se-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so7703711c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259766; x=1797864566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=dXOTVfvdDVeE6b5iEn6CGAD9mvJ+LhVGeFBYz/6fSeV5ZAvaIXI5+/yVseg3w+6X9i
         jnYSYaacTZCrsKnkkuxrGoxwuBJXCSfAbo1yVj90RynmauWDFqL/FknyOBdRqVuQoDVL
         7ET7sRwnh+gZq5MDMjS1tlzGHYF5VbcM8TAThFxaWruKiPuNB2ujPrwne1qdbYwjR3cp
         6zO0uyL0qh8C48Oj7Sj5+y7VnMfBHkoeFXDU9Erw2uNx3oBvFXPz4I9g69ZMvXF4mU5T
         cN2dbYpc/G8dxPqSEVb/qsyrS9KPJLjSmgQg6qDAg55VlnhriZIG4vs5wl+7WIITJcBJ
         avyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259766; x=1797864566;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=WslI5hpcWoGXDxUgH3OAuqYyGS2eKEvfRKJH9X5bQVulp426truEsyBAQN0l6fc9IX
         5thf1mMG1YF/A8As60rNNU6otkGTE/ig6s/krQTsUiP0ZvjbzljjA6ZH0r2yZbGjgWwM
         8syOK69XLZL6G3fXGrlGONl1CixC6cBmKxCNZsji/Enkm4zVGGn9aR7sELUOzpB4XCLP
         rLOMszv2JByWdcQlY4Brc869B1piMl6cLZ69o2kQoSczaL5jIdrcegKG8ic7FkjA0PAm
         CoHy/Zw8WQwqrQ/JlWMKLFBPwSbrQgj8XkNSORqKUefzWzSUXGQsSA0rNTA2yqNlCQEm
         H4Ag==
X-Forwarded-Encrypted: i=1; AL+hErGcHTGuUsBeoub4Zp7wH2scdYDlnx3BQwBz5Y1TtZ1GnxymMMGpimiCr7UpI5a9VF9qttm4Ih2zDWTnIek=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HQOMcRyWi0h+TNSObECwLHB6I0eJBDp0UlAuxtQtDQVWc6/lq
	JS8XW7YPFJKmxNTLQScf4DZ0j87mtAYihu0kEVDMCh16WchHfXhWfupGaG4yneNY1sOd+Klx8Ma
	vS9NB9NDPcygV9noFyCpGzpguQ0wC0txSY+GiSI4ZEhz1le/gy/mFjr2UfM1uE23JBMs=
X-Gm-Gg: AZFdTZd1AF4Z+I8C4xkh87p4b9MH9wx2ToWTkni5bIeVmY4wSJQYjL9MUbfxL/gBlwx
	NmrCAWeRzE7OFMzvpNorVROrwpIVF/2qNjt0WLFlm3UfcVhYFXB6rNNUGCWyQ9FzmqhlcaKtnym
	bOoS+WE6f9YG4//oHJxzApGSa31l93za/s28f0d5ZwBuvMCiq2yLLx2KFGwJHWM9F/Tx9W2zI8+
	FH0shS5UWKm3dt5HY0xcn1uJJDW/uLY7FPkGsEH/tS35f95048uNCoSewjofByzxsuWV78qywFf
	dbqUqvo6MDN099yGeiUlCIihrbheT4oAS3HF7s9kWrQiSK6M/28YlwnYw12p0wfRQpWC19bYTFd
	g1bb0bNddSntDy+CI1DR+XbxVyP1RvnZ2niR1tf7F314P2jy+dVBhuNKCwnJs4cRBWHOMHrhSN6
	q+ERoVbm74mlRVm+7f4sVHHP4ZN4ry/6uoNhIZhg==
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640210c88.21.1797259766151;
        Mon, 14 Dec 2026 06:49:26 -0800 (PST)
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640183c88.21.1797259765508;
        Mon, 14 Dec 2026 06:49:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:24 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Vitor Soares <ivitro@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
Message-Id: <179725976356.517218.2068397706152894208.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:23 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXwoLjwN1OZ2v3
 DO/4HpF/2FJmyHjHs/1pZnTaAcDWzdZNwVx5JcT3ZlU6qO1zXTFoKJAJWV8OlqRiFnV4bx0U7s7
 DkHf5OyVyaA/fp7c2J4pnWHfuGfwNY8A5uATbwfCnAJI90k/2CHZj5hqguI/uYs7XOKRR0uYDDc
 3Dd5ljkLWFpwjMLfg4te2o1eA+Pe2dsC5gXY4FXbAdqtigqZ/hWI6mY8AvnGAMzRg/W+addaNSX
 nNnd4Ej/JPxxtux5EtGXYZ2L8MlY+831p2oZtt4AetRqAUSmsEdd77t3FYu12hLwLmnn6tXGyzM
 EXpbrBzx6Ho9N0KGtjIwLYb/qjJU25Fnkh5s62isZIOhSiYzy9lIIELJVCodCmxKUodk27F7hsQ
 GuDqdGtb38Z3uTIZGDSq8igu/6kow/9YlZXYrta0j7qB3G7f6I8dvKfI5K4fw2bTLp1bUh2Snv+
 IYUpVVTWsU3Q7rilH5w==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2001f7 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=QzkqsynPb1MxUPNJpdAA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: q_GlhzleujzHDFn5cq8dP0GMb0X61Wsy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1fVl7BINjaX8
 va+zv1kQI1ilkLh5M9QpGbu69J8e21Y+slOva2zvK15aCtypE7XEOxw0xuABj8cqTAi+0CLumDY
 F3oPvp+EeBJ2MzXMLG26Ne6IWf7yL4w=
X-Proofpoint-GUID: q_GlhzleujzHDFn5cq8dP0GMb0X61Wsy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Thu, 26 Nov 2026 17:53:23 +0000, Vitor Soares wrote:
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: report TX status for broadcast and multicast frames
      commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

