Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639449;
	b=lF5UHAUVeuU3UgUcs3i7xy9KIGsfBT0AgdmJajZQuHs2Vk9CUrDTr28fB48LyozUdywp
	 yaBpAhbTiJcm7OTQz5bE/hl2cgUBKLlsVfxtHC2By6jkePUAiYnWSF0/N7JGkV2eEByQp
	 QjH3NiUqQuoGSCl2yD5ZLrCVWXT3Z/m5ifF/k+j98zmfIwrtwmaeQ3qWTa+r475u/RpX/
	 Rybn41RLHnk6AF4iUVBLI6Sg8/5lHVFBGqC5m3Fv5B2q8bg8Ydr3o/g6kKosMFgHAF2DA
	 JKM33Tfrn7DdHtefNJ3ekW5dr+bJkgDy5EEldCpj0s7jj5CFro4zzK1xoRvBug45kVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639449;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=uLnMC9I9je0dNI0MLnaX0SfrRLGqe3vIcfdRw4R/3rU=;
	b=KtJ0AVpjetSjIiYWWqYjdc7etppjhcVTggHjmMmPYkli1vrOKCJQ58NpPCI6lQ4/SHUd
	 nZOp7MneN5/EoQ4lnL60m6CoL+10cf4p7U0sbBwAKIE9TNHUMC2pueUiDilgFAJKO0+vs
	 S7j13iCNqkttpiHSy1Wz9Tl79QYUjg9x519/Gk9KBKfgZoPOIoG7GXwsPVlNPSsBlkiUZ
	 ecj0Z9nRPFIML9FM+7HdxrrpQ9XzVPIup9wbbrxQYXRIqWJb8wFmwRIOwjmAifTMr2VU+
	 5Ul1WD2/07ymqPOItaaHKLJA9rX4Hvysj0zDLLHPL57lpY0D8MvcTYBqWaC/mm0u1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A644606A31F;
	Wed, 30 Dec 2026 14:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A644606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 06:04:03 -0800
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
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Wed, 30 Dec 2026 14:03:50 +0000
Message-ID: <20261230140350.1299809-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230-imperial-delightful-seal-fef4ff@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com> <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com> <20261230-imperial-delightful-seal-fef4ff@quoll>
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

On Wed, 30 Dec 2026 09:40:49 +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 29, 2026 at 08:50:34AM +0000, Cheng Li wrote:
> >   GXM reuses the GXL programming interface and is therefore described using
> >   the amlogic,meson-gxl-cvbs-dac compatible.
>
> Do not write schema in free form text.

Ack, I'll remove that sentence from description in v4 and express it in
compatible below.

> > properties:
> >   compatible:
> >     enum:
> >       - amlogic,meson8-cvbs-dac
> >       - amlogic,meson8b-cvbs-dac
> >       - amlogic,meson-gxbb-cvbs-dac
> >       - amlogic,meson-gxl-cvbs-dac
> >       - amlogic,meson-g12a-cvbs-dac
> >       - amlogic,meson-s4-cvbs-dac
>
> What happened with the fallback compatible? First you claim ALL of these
> were compatible. Now you claim NOTHING is compatible.

Sorry, I misread your v2 comment and dropped all fallbacks instead of
only removing the generic one. The register layouts and programming
differ between meson8, gxbb, gxl, g12a and s4, while gxm matches gxl
and meson8b matches meson8 in the driver. In v4 I'll use:

  compatible:
    oneOf:
      - enum:
          - amlogic,meson8-cvbs-dac
          - amlogic,meson-gxbb-cvbs-dac
          - amlogic,meson-gxl-cvbs-dac
          - amlogic,meson-g12a-cvbs-dac
          - amlogic,meson-s4-cvbs-dac
      - items:
          - const: amlogic,meson-gxm-cvbs-dac
          - const: amlogic,meson-gxl-cvbs-dac
      - items:
          - const: amlogic,meson8b-cvbs-dac
          - const: amlogic,meson8-cvbs-dac

> This is just confusing and with several comments unaddressed I am
> assuming you just send us slop.

Fair enough. I already dropped $nodename, trimmed the parent syscon
text, reduced to one example and updated the HHI sysctrl example in v3,
and ran dt_binding_check/CHECK_DTBS=y, though I missed the free-form
text and over-corrected the fallback compatible. I'll fix both and
wait for any other reviews before sending v4 next week.

Best regards,
Cheng Li
