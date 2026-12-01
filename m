Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125424;
	b=A2DaYeBd3rxH6nXViPFB39XBfLIr3H1aXXKl0p5OHfjgDbqB96v/+fhyWK0NTE6YvzF3
	 igxeCJ/iA/G5KF6VTVqHyD54JslrEotBNS38gLZN9MDYKB1QyTraExawN7POxGvpothJ4
	 6F1XbdAPNE9TaUUH2baLvmd8hScHYB27eNsPeQpQ3zsk196tzIWiHY8X+EEFwAL2JpdGu
	 lt7FkJ0exG+05IrmfypMamU5zViy6YOnSO73MHy8sHasIDod+fRx/UWqdWdowJPwJDaPL
	 pxLSbj0Co6NTjRtoWlryp1iHKAk2KthDuw1umqpv0OxWlq8A83RT/9VbaY4xLqVakbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7NjeiXrX7dtczjmoc/UyZXc31E91/zuLel3KVbG+UnM=;
	b=GFRVncW/klXGEu8GvE772rVIg6dQYUuuXzI7cPnoEJYBFH4TGbgq7qjpBmFOex9poM+w
	 sKXkk1/NpZeZEsaKXXNGUiK3s/+kgQaXFtZsNPFWV/fA+nL5DgJiso+WrSbHH0whBVZrg
	 JnHSW7q7kejMtCCmvexuan1NQtBjelEtTnIoaPewf5xbFXd8vjYodomdeMezbZSWY0oHE
	 EwTPvSk8NE4DBwe0GoNr5lgWoX9HLnCvehsPXbb35RxddAa11438pJCREXEiA7EiwVjGX
	 Pp+MjlhmAUA//MSzw0JJxMhX2juTf5xWpJsueBw8Tneh4HWJC/hjChnKaANmxNIWWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNDea7wR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XG+zx0l/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF1D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNDea7wR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XG+zx0l/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsNAT3716622
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 11:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7NjeiXrX7dtczjmoc/UyZXc31E91/zuLel3
	KVbG+UnM=; b=RNDea7wRN07M3/fTB6lxbbR+CR0cXi4LGw3xIs6hVFXuF+A+iVV
	oZbRjPQaJa3VY/TLq4svQLoWe2wVvaQXMaOSjJZhvLU7gHGZ1TLLRUMrNw/FCCoo
	Y3QnGACGopHoLK4iFiFrB3IGErl27gdnS+2GPeHiok4rA27S1qfxlQXmdgUKxXrb
	DG16mCtHEsuRHz0+thEsiB0OMb0AVgRde6XCpK+qY5kikRfQVCLSCpTckeEtgbS6
	CKgESGmN9imVHANN1CXnPU+I+Jmh1Ke29jPrhQ+Hu7UAi0l3P5hC6wyEgGjbXZSh
	LoWbjQxf76d+s9IgbX4eC+Z6a6Pq8588r1Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw785xb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:43:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so2810428985a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796125422; x=1796730222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NjeiXrX7dtczjmoc/UyZXc31E91/zuLel3KVbG+UnM=;
        b=XG+zx0l/8lQZNLWHw/84uvAx74CZPY9HU/OirtKfC073k7q5SKvGaf9DAe5Ev0MAgC
         /pMrerwb2MP2SYjCPpfAsNMVyeACwlLI8psp4R1rmwrQflKvoJlzBs1kgKx0hNj0vQWi
         wdBHSFpBD3+JZz0eDKIvRlgI3u+yx58rRZONRA76KEL93+R+peAgW1fxDlgp2pkfrRAC
         3DTeirtgXO/b0VaofUFVr0qndd7QdPsAxPg5K6DBTGdy/WoaY0mZxNb5i0uxURbQ0lVB
         EHKze6UObBKAbwAkHDotZAB+O+1myyuG/5zfPg4hkUdQ9IfLrAU0+oXY8E4OP6jBYqL8
         0McQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125422; x=1796730222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NjeiXrX7dtczjmoc/UyZXc31E91/zuLel3KVbG+UnM=;
        b=zn/AsvkknPUNX/ay8qIyNA5EUwZA/amT7PRGFGLfm7UtWbuHQ8obT4LmGtQNteYOHQ
         sok0I03e7H5pgk7U/+8+hfRufxmesXMxVjhJ7Fxvryl/U0QorMPoS46sMP1KIBwp1ZTk
         9KdprrTQ4ZuBqTQ6EXjsBiT8WpUEhmGC2CmatAauXyOGZBZzJRTLJqPNybm7CraC42vP
         7PBagtI/tVSGoUNoS1La5UF0lzvqRNhDARCF4B036E03kYWw1HJuDH5EQ2NbcayXBw/A
         HWnQzSIZJAw1iuryZjAmlYhIm3xeclXviFr3pe8GobhDCVfa1E1KZAbHnZx+jWHXUmJG
         z7Aw==
X-Gm-Message-State: APuU4Z+v5EJ3+vurxmXM4rrzSbcqdVXOx/lw5fn1VdZOSCmFqwafKupf
	EiOs0Iz/5GgsjDgTWiIBhjw7/hhfo5eOsXuuTYt1n7InymUvq9iCx7QiPf4eOGi/PAma5GlfanS
	BGfb/gZhysLOL2d8ivpoaaWGtleVwdkEXcafWKJm7KQ8PllPSzZyiXMZdMPoqRXPa1nBbEO7nwI
	E=
X-Gm-Gg: AZFdTZdBtDSm16MmKbvyJNx/TyU5ASr7Aebj6WCjn4wSjSJv2FODhMoLvRWW9Jipjcb
	QYYVkSzBTNMwWee9D0Z9DlFNarwSaUMmEyXlXZplAM2opIM7Ufwep7qGW/kOeJ2TYT/6LMPT4nZ
	hUXADxQMZWMgjofHDUDz411lYRawCv+mo5WrxyRUFd2D/xHoIh+KpwP0OYM3JE8c/H/FUXqTcAu
	TvFq1TOVT3Fd/ex0kOGXPBdOZjHdKiYOr7/usIEayLjJ3QPmvQvdD2yA+0V7eJpYdJKDgO8zAvk
	GgywlkBVpg5OUgvuHWa5jVrr6kVD96iuwJWukapbxAmMfMC2FRmzAEuATIrepme2kim2avNiE6v
	pJs6kgPb8GmmUzdQwjKRLFbXCENUw0XSwDi0ntbnRfTOS8xEzflob7qoNLyP5/EbguZ3S2cuM/w
	==
X-Received: by 2002:a05:620a:2409:20b0:94a:5241:41ff with SMTP id af79cd13be357-94a52414304mr412824385a.18.1796125422140;
        Tue, 01 Dec 2026 03:43:42 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94a:5241:41ff with SMTP id af79cd13be357-94a52414304mr412821985a.18.1796125421728;
        Tue, 01 Dec 2026 03:43:41 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm69153633f8f.49.2026.12.01.03.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:43:40 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, atanas.filipov@oss.qualcomm.com
Subject: [PATCH] mailmap: add entries for Atanas Filipov
Date: Tue,  1 Dec 2026 13:43:40 +0200
Message-Id: <20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX/ORk+GueiJOS
 uyE9P5gEoH1KsAbqYXt070t7zYBLKXnJyqa3LqbDJ8zmXEVdYU2MIQig2ZXMX0Q1iDbxDgJb/XG
 L2d51Dxj9lFGww4I4nOEJ2FoZ8+j5vsW62gFwfkdMc8lBm2P880Whw71MtAp+wi5KOo8F0G281d
 WTiFN465E3J89BsPV4Yl639R0avRqNv4Zp6nf9ERkUBD36+XsTVYvs35Uh5zwDM2iytYDnQ44QP
 PFtnLGCGVBDoh01sgsc6qw/OLoOS71RUdZdo6ftMf0eqBgwsM1XJNLFHl42lAQvmVlx1PtOUu81
 xK4VylcRDrbPe0CM1hLNX7SIOAITre0HpRw64/6pK0FvyDRWLyiT8lYDCA9RASqbxayQspyyZA8
 isFB4kwtC/+xrA41wjDYMFGp9h5qH6ifuQSzgwbsfLKTBsJa5bH/X5w1CqTlOVU+7Y+K6LUyP7/
 x86ocyiHaagqREyrgQw==
X-Proofpoint-ORIG-GUID: NyIhU9yyJMpQ24FReoMDVuOnB-zxFiIq
X-Proofpoint-GUID: NyIhU9yyJMpQ24FReoMDVuOnB-zxFiIq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfXyq5UPp2L6z0E
 m3Hq9mHu9nEs3kTwnrzKb5tkJ1fcI6YiCd1kAFP3zkZe67KYWrpO99AGHIhiE6tBs4x+KVkYwOH
 GX6wzwtSKGk6ZlCoMqau7w/NmCZFPX8=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eb2ee cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=LpQP-O61AAAA:8
 a=WMUzf11mAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=eB4zZNs6AAAA:8
 a=eFWqtd3rAAAA:8 a=JF9118EUAAAA:8 a=VMiW7hfUrGPMmffAmiUA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=pioyyrs4ZptJ924tMmac:22 a=-TbIWe_iLS_8qY1gaydM:22
 a=TjNXssC_j7lpFel5tvFf:22 a=r7L4QkaPxPHajFWNI-GR:22 a=OmE4rGSwGH90ucjH_eFs:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010046

Map the old afilipov@codeaurora.org, afilipov@mm-sol.com and
quic_afilipov@quicinc.com addresses to the current
atanas.filipov@oss.qualcomm.com address, so that tools like
get_maintainer.pl use the current address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .mailmap | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.mailmap b/.mailmap
index 21af99838271..b0559c4847e6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -132,6 +132,9 @@ Asahi Lina <lina+kernel@asahilina.net> <lina@asahilina.net>
 Ashok Raj Nagarajan <quic_arnagara@quicinc.com> <arnagara@codeaurora.org>
 Ashwin Chaugule <quic_ashwinc@quicinc.com> <ashwinc@codeaurora.org>
 Asutosh Das <quic_asutoshd@quicinc.com> <asutoshd@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@mm-sol.com>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <quic_afilipov@quicinc.com>
 Atish Patra <atish.patra@linux.dev> <atishp@atishpatra.org>
 Atish Patra <atish.patra@linux.dev> <atish.patra@wdc.com>
 Avaneesh Kumar Dwivedi <quic_akdwived@quicinc.com> <akdwived@codeaurora.org>

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1

