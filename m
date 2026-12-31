Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760777;
	b=wmfaa88Avdcj01E7QqXSWN5+QdOKntefwX5h7yvwnn0MlSwy/QCQl/dnMNlHzkElHmjq
	 6rYLgNiAipMC7fsSwZaqsQKIF3PapQw9y0M6rqdlMltK32oOrQk2w8VVyYl604LYyDgMk
	 lA9bx9haF7yaidW43Kd6S6NGXZcCrqSO0KkXX6RKOmefGl3y5uLpK16buPhfI4aVuShvE
	 bi/4fVq+CWzfV0XzQGMuLlRdXuULW+2LwtAJW3ikgCpH7wECKD6RlhD+efUPu2EDZIkwf
	 KzgBweVlBl2ipHrBUBzNOpJ5Y78jmfLcmLWzDto/ugk4a7AnV7s5d5Hr4f7y4HL6xyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760777;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JdT8cBfOOKwILqSq9K8gTvlwqs4FJc4vyjvWuNO1F6I=;
	b=JPVd0nhgo/Klp3H2+1bG2D6f95CS7FFBYCnnRFay0ZIi/XtyQZzSxQIihvmoOa7zggaD
	 XcLR5uCOKk/jJ1vPVDTyjKA2YxrUCcK9DQqPMBZpcnHXJmDTG2wjLtNy2bHh44eumt0eF
	 jdbec+Nhini7z/NKF+fNJsJRBF3R3V+IlgBXSutnuSxss8OsuY++fpCoUPASAA+Nqp0d6
	 MCCuRxKHauDkISIrepD0xVeJ0sxrvEO70i/3RPN4QQCiDsMKNfk2s34MOb8rA05mo4paK
	 dqOKwgccLLautevDQX/9LcqQT3o76BOCAo/0UYZastoRdeyD5fYNWh1EYcl0wkVB6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1855E606A6A7;
	Thu, 31 Dec 2026 23:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1855E606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 9BA6820225;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 06/10] dt-bindings: timer: mediatek: Add MT6763 system timer
Date: Fri,  1 Jan 2027 01:45:58 +0200
Message-ID: <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

The 13 MHz system timer on MT6763 uses the same register layout as
MT6765. Document the SoC-specific compatible with the MT6765 fallback.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---

The MediaTek timer binding uses both -timer (MT8183) and -systimer
(MT8365) for system timers. I used the more common -timer suffix for
the MT6763 system timer at 0x10017000.

MT6763 also has a general-purpose timer at 0x10008000. On MT6795,
-timer identifies the general-purpose timer and -systimer identifies
the system timer. Would you prefer that convention here?

 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..21aafeb64841 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6763-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer
