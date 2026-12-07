Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680374;
	b=lgQRT00W+mOYCwZ2RCdCnDCRIZ3dBua+2at40RuXA3yIHnjJLJHCI85wb/k4VsWbBLh1
	 bnVulbJd0OO0e+LuOuGEq80ztUYe6G4EiQMrWDX3W+NYsOufWnqazeyc8TeHvrM/Ko2Yh
	 HDtv2g0q6Pjjngyhx1DVUWiwobe5tm+WGvxNeXgLqBYiPqaGX2VXqFZhszkuhp1GioQfx
	 EcewVCK1Sn4WRpOxlV6Nevtj+Qo0IlbvE/Hv2MReuwBMGXIPADWlzGrqE41lefEDpzkp1
	 uM0cY7QOHxXoXROog5bc7wsYR4lhfOpOGFTrjyVjijuwON1LLkNYuRnmQUm1WZvYGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=zfkN3r66tRSCjmHjisSAMcIBhR6G2T4D0mp8RACB2g0=;
	b=idxlS9TRi/UZUCFPcADXURMEWmGgAzvXn3IM+KRigLz6yP3SGkxgSP9UHga8HcB4qDdB
	 oXePCbrG5gFZqiZcAEBDwvaH0sRGJ/bJbi5+2K2dNC/15PUgcM6tpmQPgpQ+2CN1UZuJE
	 zwU12NKBuJIJH+wB8dDGqXQ+72M6YoEQ8/plj7mHdnyqP3zyAUNxRcdMvsoj+DbYHawsV
	 Frh+8g7XvDYZDi8sOVyWq633mxfeDd7ucMxraS2jAoygKK/LFnHCviMoXEJMlOpUhxxx9
	 OGsDg5V3EnbcUjJ1OshvMFVVDzIYq2tHQ1UVkYGz4y+c55gHCoQUP0JNS7A5LIsWObg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UD0PPyPx;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC62606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UD0PPyPx
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVhfU3980623
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:52:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=zfkN3r66tRSCjmHjisSAMcIBhR6G2T4D0mp8R
	ACB2g0=; b=UD0PPyPxlQriS2LGb+aIQ3xCjcH58HoeRR1PqsP7UeXR1c+iWXaNw
	jGVu3RQiov2utD3U24CmZvNq/uu9ePPxAcyfA2MNfNQFf4mLo8zpIl08rz/NLE7q
	KUi8QvV7sE/gvmrsecFVIrCfSVWk53oa69pazJP5aCywKnXj4tzRBrEsHhLhfIHR
	M/Be7CWsLIUZEMixgNjTHrkGFncSYUDqi8L6rNjfcqlEPEbVhT9HzNccYM/SXypL
	21vks3O/WU+F42/hIaa0bBhHXSKiTz6l44Uzwen42McisC96rR6v5BqC1rF2rWQP
	FkpQHOdNuERtVuXdxx4bW7Qa4owTpngpA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcet2cs34-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:52:53 -0800 (PST)
Received: from twshared77421.17.frc2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:52 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id E155F304BC5A6; Mon,  7 Dec 2026 13:52:33 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 1/4] lib/irq_poll: make IRQ_POLL a hidden symbol
Date: Mon, 7 Dec 2026 13:52:17 -0800
Message-ID: <20261207215220.2842115-2-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: 630_BsHdoaRFnSC3IapzKYzXAXOgSM3g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXx/qgW4reBKRn
 MnnY6JMHuVFYa+SMbzU4ZrekgVhPkIVHewN+RIF+ZnaFGGF3vgIWF530KPeN1IQ6luxRHm+AbQY
 zCijTRRgmlVMGmTTvmQE6OEmfmM/GSk=
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b172ab5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=4Gc1gmo1gq-8KL38ib0A:9
 a=0lgtpPvCYYIA:10
X-Proofpoint-GUID: 630_BsHdoaRFnSC3IapzKYzXAXOgSM3g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXz2IhjSI+Fvnr
 7oPTs5fE43N+3gMwWMErZ71V9XylGd734LPw044u5OeEZi5TfzwvXvQHKwKSnDD0zgxZpf0Lj/Q
 DOkaFfaSiogict7IICcA4l2BhLVi2ZwX3MEcHn/v6lAkoIR9L/bkYgtHrTA+EaTIYnVHG6ogLZs
 XKbNJ6HBm8KvaHpGy4aDNbGtTd7loHeGzWWbh/Mt/P5OSM8CdhW+uJJR7nGgXNC4fPA4m+2yjJo
 gSOZlSRC6fXdo63Rs+//bcyWCwP8ZXASaRqGwR5Lf6f9J8MuHbHRxLMpMQpFGgCIUPBBw2b8wNb
 ZGbmycsY/vmZUhx9VOc5Kb6tkOsT0ndWF6TGS2nM1wX9deivJ/PIVwWyiBFh9PZ0N8750DG7f5E
 HbVDEc90xBSEqaIhu5TyUBTN8k8+ohh2CHAGDgzOnzYw6k8DR8c+6s6hVdXC7DNYGYA5Ok1h8fn
 m4lH9VuUvaVHufbfvlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

IRQ_POLL is a helper library that every user selects, so its prompt only
offers a choice that does nothing on its own. Remove the prompt.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 lib/Kconfig | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/Kconfig b/lib/Kconfig
index 1e42f5167c68b..bb5c1494aa5f3 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -446,9 +446,7 @@ config CLZ_TAB
 	bool
=20
 config IRQ_POLL
-	bool "IRQ polling library"
-	help
-	  Helper library to poll interrupt mitigation using polling.
+	bool
=20
 config MPILIB
 	tristate
--=20
2.52.1


