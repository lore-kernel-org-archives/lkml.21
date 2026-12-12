Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073101;
	b=EjL3493PZCYBvElEBArvKwmrKkga7XqwrvPIP9MqGNQI0XMl18kpWz86VelXWj9nsfst
	 e4NUTF4eLRQ79+fONREPPlh+cbKbP8kklnWXZqV96enYyxaXx8RzW8XYCoN1qnnVpTCHL
	 2iIJuRRUultEXsz20FQ5wVoNV8jo/OSaaweIQUUCkBbOMm39pcXBUNW4x7rvawjqscROI
	 YnscC8/bFjz0H4/A7d1R8B+dx1CAQRQ5TYtPnaxiuCrYh6aKyRT4i5oo9+S058YjDpzDU
	 7sRHoQtddK0IBSrye5W6HTHrM6FWq9L86tzEQQCigVzmVunmubkHl4xr7YFKnNX2s6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
	b=P0E2v6QDmy/47kGk6WgH0DeZUe3ry/9ka4NIzSd+a1tFmxyX1p93W1enz+IF5t6n6voe
	 qraNwgeTS7NSakz5GZtDoWQzmDl13Z+t5aUttpd9WpyoW1aZNCL+vJyDEcw4dqMRX7b4u
	 4tJ7TjuHbRAgQaiAN4EbNP+Jla9xGr9kgjDvJlwdILfP5Vk5H3gfWUNogzZ+1d84k7oh0
	 1esktd2vie0EsOWI6uX/7LxZsszDNReyHq8GPtGrEaY0U8gXQsN2oCY5E3LxPsgJyWikK
	 O85sIRiz4LPBOCu5sXprF0GI8bgw5lCXLuCw1oXqhSoYl9xpgINnoqOYYAXzmfeT2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33545606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33545606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttbpqWoA
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce12248de51so738472a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073101; x=1797677901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=ttbpqWoAtw41AnEPEvP27yUusCvNXrGZuGO8i+vY/vKetU+3Ef/haelUOcZhm/cSNk
         KO3rFdZ1d5wvlqVHqQ7hZuISpY6nqHxHP6HpQt9wcrCcQ2hhfhtlD6hyrbBl6SvP5Jwv
         wBV1aECV0T27mRI98l8rye6rWjjYMo+D9f/F8BF7E4jEhcLD6kiAxsFR+wSPos6GKwTk
         12zB/XpHvzM4XTZOi2vH6cHVa5q1jNYbdVldqX6lScFA7DT5gWPCZxBAZeEJ0ZdOyAXD
         djRELBD3E8ltsnCENmo/9Uxk23AEwGY7nReecA1lZLrhqH+p1Jt14M06+xrMI1zSuE62
         coVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073101; x=1797677901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2WetvhXLq3ZaVmzYrTc08fftyRL6s07kLtDdpRkeZY=;
        b=aWnv8Me8ZMSHFTOt+4K+b160okPpTg5wOap0CTKAUZXPvADH5KJWsL26TqDge6ZCQu
         kDHIPro/WrdyDNHUx4pRWrUnFjYyQC3bI+/AjZ0QDQGYdveuL/4NPN8UonxvlLqDCxmg
         2RtXnm+GX+9EHXEpx85GbIrqfcpI7ANilQusb27PTdT0r/A8PBdKJcA2HVkP2oNBL5IA
         5TPc2Zki5HOUCouq6nG/uXPS3D13MGBmPNEk2KSEb4OlOWd0Nf//XHDfkjW+cmE/mBzk
         VGLxwcZG+vwQx91kMp4RX/ku4q5utnKk/Qp5FlvWlzTTBmkyQx9cKPT84Hblb3Ul95Nw
         SzWQ==
X-Forwarded-Encrypted: i=1; AL+hErEBt8HU5Scty8vk30SPHRivl7W5nGp0ZZGSTJiJ+Lv0UkEgxby4p0cHXS3KGbgKVRdd/Gz/pL58weJWuj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TewTqhvD2VXvtEbYAKWMLLasbVioHFHbIKVF4E0rlTMGWF2hW
	qeFrkTPHDifyyBY1yvwi9pHcImjYkMocGz8n8AnuKlaxK2EpvZ0+AGQJjbfolwZy
X-Gm-Gg: AZFdTZcihpL0vLZuYjPtD6iNC7R7/Ph8pslVit5g2/BzvSpLWsHKMlwnB1sXQn1jEO0
	b9/nGNOKIkKeUEndK0ndpYddv0n4uxKuM4xcgOQ37q8QgBr9H7wnTmYjOHKJNuCNj3oCfsnaMPL
	BFJuHBrEfpFly4pLru3LGDF5SIeMwKVC5Qx7dFC2Ruc5ToVtzOTUU+QjDCaVyygn4se3y0Nxohn
	juCPlggSO2hrRG7r6Oaw9kO64QNFaG0ss9NLJer+0yHqQf39FwZuQpM0jNa/ZlItJQGUcGqTcEu
	ErXZUsQ4qDHHWIRZ2P7D0AR2u/0frR3jFK3IjRumadwq4t18PCpKN6mfXbSvTG1/JA60wssJ5Gh
	/ZJR5mc1JbNxglofTDl3yiObONf4xXcjp5EE2Od5zI5E2ABGayDwixMPXLD82T70GjDB52mfNxF
	netVjeSmv0CTwvz78CceIEtlAe20ArDi9jzuw31S5ALQlgZ8C3o5B2OmQHR6C9IvpLQKtFsYJEF
	aL2tKHameUcTI9XfwvGv/V92dGDpx4fjx+o20wBT/OdCGtKC5IzWIjEP0NQ3YGLuGfXcOxNdZ/+
	HKcB84DodrUX/nCSYl0NBkVsHPhic5oeOgcbQ+IKtRqR119yWpmNxryKCQFTTeF8FHO/scWxyGi
	O4dky+TkrLVAeInDo/uWf4BipjiFFFIUaAbkCYySV1xXIWik=
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr515544637.24.1797073100529;
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1aee95089sm30115a12.9.2026.12.12.02.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:58:20 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 20:58:11 +1000
Message-ID: <20261212105811.3763110-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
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

Hi Xilin,

On 11/12/2026 00:05, Xilin Wu wrote:
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;
>  			no-map;
>  		};

Thanks very much for this series. I applied patches 3, 4, 6, 7 and 10
to 7.3 and booted a Q6A with firmware 260916. HDMI and USB 3.0 at
5 Gbps work well.

The video region is too small for the Gen2 firmware. On sc7280, Iris
loads qcom/vpu/vpu20_p1_gen2_s6.mbn first, and only falls back to
vpu20_p1.mbn when the Gen2 file is missing. linux-firmware has both
files. The Gen2 image needs 7 MiB, so with 5 MiB here
iris_load_fw_to_memory() returns -EINVAL.

The firmware device tree has the video region at 0x85b00000 with size
0x700000. I used that instead, before adsp_mem to keep the address
order:

		video_mem: video@85b00000 {
			reg = <0x0 0x85b00000 0x0 0x700000>;
			no-map;
		};

With that change all the reserved-memory regions match the firmware
device tree, and Iris decodes H.264 with the Gen2 firmware. Could you
use this region in v3?

Cheers,
Kel
