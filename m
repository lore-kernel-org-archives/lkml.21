Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533866;
	b=e2iQ+fR5m+JewoNmOhMUavR5PwQLIvrBGEQRBnXuaHRG7S/iNrUGK6kMzOLJlTtpxKyA
	 8Rr0lu1T/ckZyseledBHbxNpXpfwOhF90wXSofqyHuxv56WsLsPn0JJ32YQkHWyBoIz94
	 ICC+K75ddAFwJ2NChkdtcUcpyx8GTCYG1bTHeVJjCiCFU7Z9T/mpAEfV5S2gQzcwAf5CL
	 DOYBKXmia0Q/qjlEhOWONXcsdE/hf4hm0mDklX4qgHLsHpt/pq+G672+DxvGca4aVUeMo
	 8/UGOPHSuvyFDaCV13qQG4ofru3vJfXWfPFCIkvMI3Y/gTaMoStf6H+xVDeO/2Mt1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533866;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=OuYX6lJqJ8aKVZwMXvVuCTfo/OGSvzxY4o1qYq54Le8=;
	b=Mb2mhLP3d61LQfwE/nRdG+r7qJ3BlRLGgVIARbptsuAO3QQZky2ssseIqRA7dOhZIZvQ
	 r1pFPKl8/HKmUvSIPppFPUpUGsZoej3jm5rgqVSgkIkKpxsZsJjOtySN1vUfVXHYL1cIa
	 c0ajIuQaFWpvnVyAnvoUJ2OHissu2pQFCHwGZDcTrJ13SmQKbz6zHwNQfx/cXmkh+dIGs
	 vr15VNYX6+Oyn603lrkl1tME8hJufp+x3sOrD3Fi+QblEjDAQEcUQQwT0D9RFNRugJJK2
	 qNVZ48G4ZGTdjAdo1kvu6V5XDK8KmHtgPTkqrQjz5VqVRzRzlCaFiF8Ce/yA3AEIJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA9606A31F;
	Tue, 29 Dec 2026 08:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:44:15 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Tue, 29 Dec 2026 08:44:01 +0000
Message-ID: <20261229084401.3744071-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <db1215c4-88a1-424d-aef4-988236977503@kernel.org>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com> <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com> <179846250314.103090.3795572184682660547.b4-reply@b4> <179846259035.103090.4654263661909754400.b4-reply@b4> <20261229023921.3722146-1-cheng.li@amlogic.com> <db1215c4-88a1-424d-aef4-988236977503@kernel.org>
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

On 29/12/2026 07:19, Krzysztof Kozlowski wrote:
> Heh? You cut entire context. What is this about? Also are you just
> confirming here with output of LLM? What's with such practice...

Sorry about that. My previous reply was meant to address your comments on
v2 patch 1/6, but I dropped the quoted context and sent a bare summary to
the list. I'll keep the quotes and reply inline from now on. I'm preparing
v3 with the fixes from your review and will send it shortly.

Best regards,
Cheng Li
