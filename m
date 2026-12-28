Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455041;
	b=lVUP0rW+du5jwuDpe2be5ZpF5GfJZXfc+gXTbbr1AJrUVNuVk70HO9TSuaAwXDp1T3jy
	 Cg7YwXrPYgf28hILQFPw7xnSJBODQ3YYwFbKkXBhGXwJ6u1VB2APUWo1OSE8g1ROIpDL5
	 phkWHyiesDs1+IuMyZBqRsJ4j4O05GN562rqJHT5+XZ0Veg7MTzx/kiO9cgImCyP4zbrC
	 Hgb1mG0StmAPfzpUmHYlkk5NUqUCo6+HPueMfyc2GQDbclnkHsO8tcRo4bz2n4CeW7tTk
	 bPq8AOOpjgE/vc1heWTWqCGLBPDOQTFEeDFkMNoF5kAfKq25dP3wEOTn+tgqwT0Omvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455041;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=NFvFgLoLUwEILXhSoUsqmpJkblG9eriPMA3P0bZlf9s=;
	b=GJpuWETpfiUFNftcOOOCRh9Pt+2viZQ7MA4lbxLLwT+dYFpi2nVKnfuTbyCz6Fen5Qce
	 7NHO6eCLZ/dDUDu/SIjf9qibV5MxlVi+bjiuhoyM5t3WAgqur35HPjo+9LSpPVZ/wat9H
	 HGiWGdZ5BAewsl6Qt/qqIh2xP3fwB6Tgd7BKNxCM0uSSaiMs6omN3WF2w9lcdVXd4PWXY
	 DPXOh6Yl8VUUQshoyMMmZ5vI+uWaszkTxBqAEzXScEYG8LfdQC2ctUrK13TEfs+FCEbzo
	 rKm6x+HtDzbXpHjSJVEC591AnQ1knv8L3ljzRGBLPafEHlb5ChJ8lJvUmmBaefpCWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EE2606A31F;
	Mon, 28 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 02:50:20 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
Date: Mon, 28 Dec 2026 10:50:07 +0000
Message-ID: <20261228105007.3561025-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com> <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com> <azItV8RIxpOd3SSo@monoceros>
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

Hello Uwe,

Thanks for the review. I've dropped the <linux/mod_devicetable.h> include
and changed the '=' alignment in phy_meson_cvbs_dac_driver to single
spaces as you suggested. Both will be included in v3.

Best regards,
Cheng Li
