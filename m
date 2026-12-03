Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287677;
	b=Ih1O86Rqqvzjh78G5zY0tijVSvFZc5vCrTxkYvf007Yoo82NQrVh8gTqy3tR1S1anCwI
	 hEOEQ2jZ6R7JWaRlm2s8r8XZd1V0iPbbqNmRbbvu0xuIKZrZyH28/LDUOV9fDSLvrHd+o
	 u0ewZf0kn1VLvubJyZbXf/BVsXW6k8v8oybWp31OzXAoMKioQyrPyZkqit8NGYBebg1CF
	 JI6tU6Xm5+x23nIJt2MZ6ot2xF5ftG0xYigdF4yuYc7UBO4uzUaUwNMemMMWuMYiFVERy
	 KTiLGSuEdgj5bofY5eEfoEQFPR3X4G6iUs84Ej9+6cK/D0Ei6XmfwtK4LS8DNOzySUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
	b=qeuJkCJwBZukqDVhXtkFlMOcfLpFu+Msy/Jg0nkWIbbg/RuP5Q0ciu3rQtNcSZ7ts937
	 vGFEJiThXkO6141U2kSvITNum/3B84SiE1bW4rFtrYkGThaSNDJtfPX4CNDWjZKu595mb
	 +t46jWW+gwkMMxYjpItIhKayY/ZokuKbfIjLexx7KLCYUlOH3auF5CCU2hn9ZCrRsKphk
	 093Ex5sw3ZokvEiLs0eIhgoFqJqWSS3JyeKe/NvFse2exzivTYTQkTI2vqURXEj+5Negf
	 0G6oJ/+Lx+vzXb4k9QVRqrhDLdSCPcHLjFm2UVuQnddB+tZFyKdkV5nk9i4Ymv3SYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JuC6BUBA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD52B606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD52B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JuC6BUBA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jrH33224537
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:47:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=; b=cx
	UojN5MBBtFmEc8ObK4cMLBlbNVGp+2BrtioANzAi6ZK6fDp80grv/r8UcbqcdaFf
	MtV5JcBbh8+o5r7N1OccvNBGSunda2NiBawbJlaV9wtrjx13tfQIq6hyokXPXhi3
	OrKdgRycBm0DQ6BZTKWVydEIRwgT0Z+JaBR5Iz888C5/GJ6ucNVkS2MSB/vuOqI7
	GJz8Qo4ot4aztw2r1z91q1+8EJxuOHt+dq3VsOOOFSaBicBLy1oPCh8IEGZ4pRE9
	p9xL5rIaK+5auOWfR0OhU5aj8dLjxCpZGdyWiX86PltRRF39t53QQhTLYcLIbuHX
	nBHPGP7HIWrT1DtFvFwg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyvb0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:47:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1577453885a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287675; x=1796892475; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=JuC6BUBAdz+dP+xOjFHNTDxAo40mT9ARoYbzpKTUrLW8mrv3y7fLk6xYZyBTiHmICB
         rf132zDmPRPbx3G3EheF/Do30PntEWUVuSlg8sn5tEMDUxhuVIwkXImEtoL7qLuR2i6D
         qc/Zi6GL58FSXDIEp3O89hMs2UNBSDaLYg2/Z//2VRut2eWCoNsTBjCk9rh9JvVVe3sl
         6+kULINta5cg1xkiLRicC68Md3M5vXr2SlFUOTkEwsZ1+64bsjTejHaz4HlZVgK2liTD
         h+6PYyv1DkGhNrlpcMdlHoZwYhbsPJPmEs6mi86WAmQtvbvdJycrXrgJaorGoBWr99Ye
         PXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287675; x=1796892475;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=B4bUsNbnEL1/jdUEL19ofq7ikl4FkW2hwWgtNIAX9gid3m3HhN5faqufffvqHZthpJ
         GB42SSSlPgwtoHYsuvsy9uaQLOCT95rWhz3MlNvwdoa8OCycjTQRAlBmv9xATpE1lXUO
         AbnQ8KBDP524B3GXqUufEB4h+UzpurSWnWqUtZN60+7hIRY7nocTVtxegBjnQh4pMAge
         QdzHX1W1fFlClIO9Rwfs+QsoQ8NQxdKbOKdyRb96UQkmnAVaGGF+ljcWmmdi0NoQo2qf
         fO0KOFP95h/DmeXydunigVbZ11OnTte8Up4NGiFXnPlIq562Tj3ap/x0eLx70aMCmdhm
         cIEw==
X-Gm-Message-State: APuU4Z9zhCOnff6o5ueYk1hf+wd/v1lo8FXf/kU9ydWqt15Oq999MU3x
	aBMWPjhx/7xKmxuRahJXpQfRptiKT0yGZe3MkIQunRbyM92wFLvYLb6XY9HbMJvBnSTGDpP3IBK
	PApU+6fc3k1s1Jkws2ounKnD5eEoTQ3mhljagoWlv253joV5sqnG2Qeaxjh4XGbho6PbEjrqdWw
	/ARA==
X-Gm-Gg: AZFdTZdnKAih2RUBwCflCoxw/K5D6MaWDEZuIbZck/I08UXbSVnjf7WQ6m71Vzipwda
	Gr7OBRbT/MQ9PdoE26WuKKXIaQ+RZoIhB/X4A1TXCtzBEPEmNYBi7Nk2HdI+31J5V/mhVtY/mB9
	kyO4xOL5gyGJz3xnY/ls+MNdpv8bMg9xDbafHK3b4COr/+G5jyw8uRbWVFzyl1wCvz/CwrfdKj2
	BdB2h7b4emhG+3UgklwSG3ohFbonf5n16+1W8GDWZcZ2Tstxv9ykwm449A7moazOhp6jQKABzKl
	yYhXUItAaJHGbhTBEbTAL2DnDoTboG+PPMbJLG0/Rl6ZOactsmrn0oN8dZflVdH9ywa85bIP2eD
	gnMLGjjxMkcSiSFEwx58mNkLuYcnFz3g+V+S7PaM/xvnFie/fCfrYCexPMoi9OZlbBhvzL7BjXg
	+VB1UBOszS7oey1+5Xu75ZaQpAyDAD5tBxm0ZvtBEUz4HDGETJ9eLGZ8MSxDtJ+pSMFT+52Yt8K
	dc=
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8286884385a.29.1796287674953;
        Thu, 03 Dec 2026 00:47:54 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8286830685a.29.1796287664915;
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm17858070a12.22.2026.12.03.00.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Date: Thu, 3 Dec 2026 09:47:41 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] OP-TEE fix for v7.4
Message-ID: <20261203084741.GA136796@rayden>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-GUID: rfHncFJaYdjaHQeqAy7b59SCPTPD0I3R
X-Proofpoint-ORIG-GUID: rfHncFJaYdjaHQeqAy7b59SCPTPD0I3R
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b112cbb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfXypetyQho2RlE
 jInNrAewJalEDVbePIWG+nUGSFcfQOglrZAJnG+RPc8uhLbqWHaHIfOZxahZnlPFsp4D7ptA9lm
 JLULC7FOztdU008bm98hg3wq+QX+x+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX5uOR+LESgG0b
 VxZjlrAB09BPfFiE2veGTrQ7k4EWaFLACKCIAqapjtmrptXEgmaTTnaEIy8oT0rSMn0D5amPWh9
 75Gaar/3gsu9K/oTRnjNubBZAHrmERmKnpSOcQNb4bZld5qA39ZXb8sKkBX/sbGvdFjojlXgOV0
 mhd2TPCigAS99Zl37Q6kVgGbMuYSxf10OLdCTr+mAgL+hNaWD53xWcAatAO6yWGwLOi4BY6EBGk
 vYFVVAlxh+npuO759Nh6XjFZXjC3C00pFoRGUADFa5Dwl1x2jCcBEwQocw2/jywu2+RzLZDPEts
 wQCGJLdTPLy3ry/HcQTiMlQ1AWhUZ9AHAeuWRZcWn31ZmHtsNKA1Ir2P0006YAuXljuap7VKl13
 t9UwpJ1fYg8+QdTFqlPLxmhh9XP9k/iFeHHTdgol7hH7WV8pr7R/v4wVnmMrDE9iCqYB5EnMN20
 klPZhJrHbVCAsz+ncLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034

Hello soc maintainers,

Please pull this small fix for the OP-TEE driver.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-fix-for-v7.4

for you to fetch changes up to a06ba9d002b09160f99b19996ea244726765811a:

  tee: optee: allocate a bitmap for all valid notification keys (2026-11-03 18:25:19 +0100)

----------------------------------------------------------------
OP-TEE: allocate a bitmap for all valid notification keys

----------------------------------------------------------------
Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
