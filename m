Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980697;
	b=CtNS4diDYZ7EHSj691UWuJ/PTZjy9EYNlWdPb5ZBQVNb6aa9e/Y3TDW958Jk4o1o7h8E
	 KxrQbOwQlxbak8ptKRQ6xVdalxy2PSYsShDI89THEm2EOefJ/h877HhNowBAq8fHgBFWa
	 sDl4REUK3NEz3enmShAhm0XP0A8VIRI3Zv30sst5JxsM2h6lm0MdUnpnb81xvqIY8W5iB
	 t0mPTI/jGMWkLFaWCdRo5nMGL/xi7ihdltwZaY8JKENyFRywrbBeEgVm8UQTLq8zzwjr2
	 bWK7lgOd7pbW/OnAUX0rwPgU0vlU72FPfXpLJotrAWlDCEeZVSH95SHRoIzlyv4Uo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8BDQ53pyFFNSvMaUPJiNqpbpRjXnQYgy2uvMciCPX4o=;
	b=Us/KuxRNcov3lPj6dd+446Jih7xVFPV2yBTe+3lKqTTelx3ZlTiUTRDWxa4u6R2MLnkY
	 8XdbLHB/TRQXRX+3mEO3+cBurAsJJSC464h8aI6jExH7+6lobORU7svEkBuqNh9B947Vx
	 yPVkg/RiHDW5LcN4D0w0FDFFO+McWfBmQ0pQDFxCK+U7Tvoecn0XVsAXmklj5hRH/V697
	 vf7a+9NiVg4qfSKxqMYENPT1N2Bq5OkRImvY/n+aETSGS2XQhiWLz/0GQE2mfrsrDlsr2
	 96aIbZMiozTsC7n84L2IPSYt87bJrYiIM3LVl8Q2KlILfWa3F/T9tZ1pxfXDg6jyOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z0KQRMl1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSZrpTbJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C403C606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C403C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z0KQRMl1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSZrpTbJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXP62019627
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8BDQ53pyFFNSvMaUPJiNqp
	bpRjXnQYgy2uvMciCPX4o=; b=Z0KQRMl1Pnsg5eep9wQM9Ex8G8EYCsIPYa0An4
	kf8VJS94N8nJLKmqntf9QlOkqthjITF1GtRN/13ELkCvG5dAEOQhYob2Vp0XXYEm
	V8QEzEgVm5RX735dZVpvyAEIqGdWheqfpfxZXu8HIVXOsGcpvqJGsZfVlOdrCoG1
	Pux80vMMz8+Qfp3u0fQzQuroxVFBCyCqd1xTA+gMe9YfrdZeryYfI63TJhIYpFaV
	j1VpM22yMk7W0WueOudCdu9YU4C/adwNNvE+xOcYNaAMhQ62q2juDa5GsG5utl+3
	Utcy/keBbtRt89F/cKz+CTzArU1vZY8+ZzGg3i0sHPFRcgPQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tney-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:15 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-537548d4bc0so17622391cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980695; x=1797585495; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8BDQ53pyFFNSvMaUPJiNqpbpRjXnQYgy2uvMciCPX4o=;
        b=cSZrpTbJORplb3dFcxveFvDcww76+lCJD7uzbDAugxQOBcXzfXNjur60TD2sbUwzkp
         mPF29Y/2AdLXjXe9rtazzL0Yjj/Nrp5/Q04VNvVqw6fR+F/QSREfbJ0F0XT2drrWXlnj
         9M3N+4YhQiMEn9vvwPT2rBYXkn5jGUnIVrfPq3APc0nNaMtCHsKjIMGEPGFCzuUAnY01
         gt8trl0KGQAXqbQUsgqgvq66Nd4Z6TtKmDsbEeRJo+YTKUuUDHtELO0MdmZ/X/jEhx2M
         kqAmiHuvyw5IZXQjVgQ9VeM3PE0+wGW0lrRyYSEYVz0gJtPifTW1JTWy+gqXh3TNp6iN
         g2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980695; x=1797585495;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8BDQ53pyFFNSvMaUPJiNqpbpRjXnQYgy2uvMciCPX4o=;
        b=nnqmcumlCRRA3CRiNGr6V5WhUAytdbcb6qiGgLVROM2Bx3JTOuzoGxf5UYZUlJawuf
         aZWBNBXiHLkLCulSD93sX4VU+EBeWxmWmnhHFVedsU2UMgG4LmTAaE9OcYGkzjoOf/NF
         c/07JIMmPwiUxuMDXeoXuQuViMnn5h5hc5b/WpsqaRT0S2OiKktEXpLREU07eXrzP1Kt
         smCotLiOWIqFyAPi9YBACPJwOdW92Q3ebuoW1JCf4k0rZqO/WXHq+YOiyJRws1T7jR0R
         GX/l6q2+9s8DHR1kDy79+L549rn1RZzV2LySH3++iLrz9W1UtyNcDn1faH9zQsoA8Ryr
         9NyQ==
X-Gm-Message-State: APuU4Z9eVsW1UVkClzdiugqhknvUQ/pBVnPcPeLMsk+S7fwGRvnD1CSy
	clyCHaLTRuHoblBxEgvS7ljTF97KTdriTa5FrUILc+ll8HkzNp1YK+cMah/UmSxzb42E48auADm
	Z/rPNrDOjHJ2lIVC3ZUCBrjO9jdNrAnBPl6vypmlCYjMrCiRdhks5cy6DFHBisq8CGyA=
X-Gm-Gg: AZFdTZfY99KdsOWPcBzKZeKeB+7X0jp9RVXU51YKXf+yPdmiQgsxqYltheDmdpaFvZV
	DhOt7XEOU/GWNfbWf/NQGd++012PZz9jrEUJpX//Gg9YtGrLrGL8CpAfEtZBce8Wa1KbH5tvH4L
	ikSqjKV4a9UiEITl4pCop1LQAyk8LF7X49zbr7NEt0kwZvSEgVF6xTm0G7Kh9Ljxhu5aepEawlv
	0RfmBtAXL+XULuF3DUt40RS1yGw40HnNJ34xP71EaVB7qVRnAP3VtuKuXLN3YSxtkm5J+d/4Yst
	duM1FZrGPDFQrH/Hvw3NnOZd2606JHobCZvRoK986Uk31/C01BU9xcSu+Ge/p0OAX0R9aHQOO+r
	8lUoFd4ZhEl4kU1wXnU1iyMdAcYquHMQ4TMkC9T9yfFHHt9x7wXlfnNti3WIKA0/bDxQ=
X-Received: by 2002:a05:622a:1791:b0:536:6ff4:6529 with SMTP id d75a77b69052e-55e9915522amr38377861cf.64.1796980694780;
        Fri, 11 Dec 2026 01:18:14 -0800 (PST)
X-Received: by 2002:a05:622a:1791:b0:536:6ff4:6529 with SMTP id d75a77b69052e-55e9915522amr38377501cf.64.1796980694116;
        Fri, 11 Dec 2026 01:18:14 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e59sm4083043f8f.15.2026.12.11.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:18:13 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:18:07 +0200
Subject: [PATCH] MAINTAINERS: Update the SPMI subsystem git tree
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
Message-Id: <20261211-spmi-maintainers-tree-v1-1-dcc0ecfb6031@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4Vcpe3YhCbUUX0U8NHFqt9BYdqMIp
 e/eqIc5fIf5NzKowOjSbKR4i8kzV/hTQ2ka8gMs92oKLnQ+eM+2LsLLILnUQY2LAhxce+67Nsb
 RJarfVTHK59e93v62V5yRyjdG+34AVu7LNXkAAAA=
X-Change-ID: 20261211-spmi-maintainers-tree-2045864bbf0c
To: Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=911;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=ElFlAk0Ph7J788vVt0K+0e7gub/HAtzZ3IQ/tHO742U=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrG7/TnlW0DyQBAbdrVsl1Y0Nf8epPgBf1fa581
 SHoyZeNygSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxu/0wAKCRAbX0TJAJUV
 Vu/0EACNQYXETyAJVhsQy8QZHBKaI72eyBziLLrzCg8sBTV+hXVuFucT5yzD30EVGR0/L63G9Y7
 2/uT6UZYc23uoS1uTy5ExrOQG9CSiOW1bdvJMenmLr+T+vEjuUuFPNg2/aXdM+VioMe9+8/MdsM
 oypuarudiCPUgBZDiVdM06bzME8WcfiZljrjzbffauRfE3yVZrQehyzLvSYO2FrHhl5IuExiCyo
 eAJDjPqKpljtdceEXuidh/Cjea51smH+W4kz0S5KAoLK8bB6gCgxwnPos2dpFt87qDkvxINIGLW
 RiQnfS5NHA0jZ5PNCbWb/+XcNSIGx+nceQ9JCGW7ugJoB/bLasA8NK1icUC8jbP1l4Ao/PsSra2
 +e+WPw1yTdTv0lR7Jo7dstmdcZGrhwLA/KN6/l/YJCD0kg4evsR3rA4TnMH4tBZfdwmXo9yGc/q
 Eor+a+IFtN2lrKtdruWspjLsWleRZCzeSVVFeTg0oEUkA3KhmilYxTzxqrMntqoAf/j4Ah1Koqp
 bpbs7YS2K8QdlmulMleTK+GXWbZ/wU5+2d54P1I+9W0IaH07k0BKWhTU8F4maeCjkLxAPIjv6iY
 f/YAEaAAQfawSBsM8JPIL0340wxYwZzMJqk+k1gHdX0ueiRrlNAfbN7QcsKslUdUSHciPDSCcD7
 dlQACKik/GsiMSA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX0zK9PHn1l2jX
 GLOWm5y2/V+3UZK7891ZpTFn+QNtQc6xPipZ8z3VSDPaUYwOMR7Si38sHTJ2ejkiD6LuYGA76zj
 DdJag/sS6qIXTkV1Kv7aBXfr/AZCAtF6eyiVXQSHj6GSoPXEOFDr6tWZHwtvReWVBDR1T8C3yrV
 NKI6xTrrIRNOqMztF5jzpH7T7lEOdbhfz9FoezO8obLARIapQ5K7QSf7+9c45L4FTckERK6SfQG
 xba3Bn71GM1XPSW9B8pX0OOGYP+FhbECh86sMeh/7On2DiKnmgxtw6SY5TJuDeVfElAo+mvXcAA
 qnW4WqWEtWoUqS+H0yS2ef4yQrItwd395e8mHZtV2iMh0JCJcqIur9/t7ynA+TvPx6zjIEyEgdK
 FAIGYGRrO1hylzTGvo59tY8CS/eOHetqBwcYuEt8bFXgQxhyFlg4WQVYgtohZzo5L08z3/TFzv8
 r9vCiNNQO/+J1ZZO3SA==
X-Proofpoint-GUID: 1eofkuvZ-Fsujnn50gosBJmFGVMJKrUa
X-Proofpoint-ORIG-GUID: 1eofkuvZ-Fsujnn50gosBJmFGVMJKrUa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXw1+fRDJGD0jB
 nQTa6T4Tf9kPP9UUK77RA6mfqToz1WFlsm6GLyfOiaMVzJSdL7m86TByVcZeJfnq9yFr30upI2Z
 K90pXDY90ks2a/ndfmNK3JftjuoCKUY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bbfd7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dKJgGYQ0xWWxWeLQBc0A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

The SPMI subsystem now has a shared git tree on kernel.org, maintained
by both Stephen and me. Point the T: entry to it.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5..f059af9a1d0e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26966,7 +26966,7 @@ M:	Stephen Boyd <sboyd@kernel.org>
 M:	Abel Vesa <abelvesa@kernel.org>
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/sboyd/spmi.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git
 F:	Documentation/devicetree/bindings/spmi/
 F:	drivers/spmi/
 F:	include/dt-bindings/spmi/spmi.h

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-spmi-maintainers-tree-2045864bbf0c

Best regards,
-- 

Abel

