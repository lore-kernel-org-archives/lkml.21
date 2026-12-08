Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764948;
	b=l0iMj7jy2mYJhLPP8czOkFm9w+jiSCUAOqgxwSkb8zbpPSc6YIPwPRlFhtz/obcJxkPE
	 TIfoG0kRKRSho9cnqFkfeG3Kw7xbvsbCz4KcSlkc/+ayvYZzdp3WPyO511//FcZQp+2Gf
	 PCs1DPUYH+TG/SihEep+6ipFtyVPDI86i+RavIzebDCP1ZZ70c7OKsmrMuVc2eGqVsDIb
	 Eu+XaDDUSpXIyIGFwVlLwJ6Lh0nH0VluB+eA0PWrdgdZ05uWDNwUD31AZFan33l9ZR12w
	 2+GnjbDxZXdfiNNQMYiyX0kNZU+gLA+Im0N4RsXwAkUov8nIPLQfLDijOOdFQw2/c1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764948;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8MrMuUX4xYktnfLo/7Rb8B0+0yLt1DDD6yiKWbryuY0=;
	b=sDDcGOSLkypXvEHgZwi6rBaqUH2tFcDIX6YNIPWYVNmMuw9Msn8XnADkvi3yYAAN+gdC
	 2YBv3TbXF4dW/Y7gkNviRtnPCPmmfY4yX1Q7ueP2CzKoY3F/IAymS6YARnagQvJKlMyTh
	 fW9y06K5M1YGhbMxHFNrroukxZNooRtNRCVtCOcNhnxVWs+BRKGQ4L6xs1XnfqncSa2st
	 UqY6UmcpyfZKpg/yiae+DRnd8Ga2FXWl5Cg1uCMPapUPRbHic7okvxVMjV8ay4jnjg4dm
	 I0DLOUC+npu/MLvlEMs0vTo6ScieVqizC8gYt+lkQXov4zQvIvSyExpLE+FmytslOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F7F606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F7F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92123971d1bso2392406d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:22:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764947; x=1797369747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MrMuUX4xYktnfLo/7Rb8B0+0yLt1DDD6yiKWbryuY0=;
        b=dwA2w47Ok8kr2D108ve9XXHhYU7PYHDOGBaYg5azg7lIp0jk/CccnrNgca6oYTTRRZ
         R7/gGr0a2kPEfCJLI4sCIeVjLG/6LoMpIK50fVmUyPw9Kc0AjjrMxi8TxkY5EcDe3Uqn
         wVpOvhhS53oMWp2du4vZun6Aib0O6CwM7Vrsk9KMxWpxM00QfSlsZ9WPjX5PuUf6cEuN
         njUuDjDgC7MZzuM56OdcEI28Dbz/8luYw6Cm9XNuOCpBPHBTqu24T2U/jTDng/HIOh9k
         D2mFlaZvIySOmzUL6t4hc0TtITe+xjhxaRRczWv+koMyAa/o6PsQVrvvRU7KW+R4dIik
         eOZw==
X-Forwarded-Encrypted: i=1; AL+hErHO/1nVieWj7Yxp4sUfy6vriBYu5HHp6FOid1hRmSBt6b9PWnGKJOfm7w137dlHz8HuSAIJXBbsZVScKFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WMZbykneQJc3B2JpnYAtwfcVXR1azPCa2jF81Wf0ptXZS/y7S
	uLWnp//grX6ih/VQ/tp86I0kLYZL09K0zTQ92Xr601wEmzJQBcCCoFLP
X-Gm-Gg: AZFdTZeygHCQjQfpTT2OeS0TZZcPCsTR9tYJtN9zEijwB0Ko8cWqTPtp+9uBDtKcGka
	fwBHXPCp8Teu+LMKwiEb7TE4/H9QWLpR6TOPzwvGNP1caBfmgjLE1f/Zr+APT+YLQNcdjocB21w
	VH65HMYCOQpj55aZMpMhL0RZ7vmlrtCcW+3UxWNoFiFLTHjT7t/eDS8oOfvNWhpE6X79lzCfVFE
	DI+bezrTtsuo7EcaJVREJYGxzwhRykLB9lq7RK8zh7O0ltMRKDHrOG9+cdd6ZwczzsG2tpYw0o7
	ygGsLKUK9kCHckF/c1d9/zFR0UBTafdH17y8eceIW5KDuiGsdUXq/QGwoou6bFYlj7NF3TLQIoz
	iXwDEdoQ3sl/JJKm2L5QsGPEY/9OxQOJl4/1j9302sKGcn4fY7vubtlhzc/8J9r44c0ti96UaTP
	UHV14FMdsMei/yvIexZkRMaM6LodVv+IIz7sEgOx7dKHzOCOyb2E/85ARrUtjtXiyc62GbbMdvs
	JYa4f1UK0YExAHZvnPCLgCutlVm7P7vQVBYA7gaNg9f7YvLfZTsSvdjkaKhBJfJKiTqe3scc0Vj
	wL4OBiZR5adyLe5kblB77l9LLO7J1m2y7+9yq+J5+fNrPl7AMx/vTk5qNn2+tWPL4FpD6QAZ6S8
	5cDw0FBy8jU1Iwwn3d9QrokMMWlt4rX/UwglXruwGqZpltBE5cvgU
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr4720181cf.76.1796764947117;
        Tue, 08 Dec 2026 13:22:27 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c444a30sm5563481cf.14.2026.12.08.13.22.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 13:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Subject: Re: [PATCH] drm/bridge: adv7511: Accept S32_LE I2S samples
Date: Tue,  8 Dec 2026 16:22:23 -0500
Message-ID: <20261208212223.11173-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
References: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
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

On Mon, Nov 16, 2026 at 04:58PM -0500, Joseph Telaak wrote:
> drm/bridge: adv7511: Accept S32_LE I2S samples

Gentle ping on this one. Is there anything I should change?

Thanks,
Joseph
