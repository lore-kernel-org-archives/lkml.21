Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383386;
	b=x5GNMy1MRBR4llUe+8KH2QzRk/y1sQTB0dJPnsljaEi07ZV1f8pKid4U6h6tcsiNlF4O
	 cEyi2PpUafQrIlFLDy3EEWv+m2njWGd8qqioL06xRaM6n53baCPQojl35kRhWr8IfYUCh
	 qQgD2dQfyFfMYdDVNxAu+R4OPZir1CSSU2o2KLLCpNxWRCQvbkDf0XfsWYfXAOMMhEnGU
	 B1bNUbTd3o7tzWbSxAGmKw/yDG6gAFsDBQ1F+8UzBRG3znpRmpVC2Y40mB5kJXP7aa/uR
	 MVRk/gJ+mEs8ZE3gEdvMPJI6ZIkMyB6eIy8bRcUPD+HOGdsjbA9+W6rUbE53/l1my7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
	b=Vlcj6A0l2B+438p9JsouirkuNndaxJGethwGnKxnn1jbKfSGsGQ3Md39XeGF/65iYS8D
	 MQzf/oixrSAlN0xy4MGqXZocqyGBTmmYns4ZnbatId5AacqNuYkFpA1nWdeR+mmKXvF5m
	 /7VSgA0GJUTsfJk0iqrEmSNObhDqykd7ZHSHcUbCeB77T4cPU7LjroUbvr35SWdrJH5r4
	 mtuW8/l6YUN1Rt0F5HITpHCDELoewWgyju8Cn6ti1JAmeWw5jZonRHbvvSFsXyTFwDLI+
	 hpU5I0cxUV5ZSfIedlQOIbyATVVdQLIyK77lzD+VBR3+clNYLkbROiIBsFlZmhX6CUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8753E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8753E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so5080635ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383385; x=1796988185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=eqvbKycHQbzlxUU5YcI/febuxNNV44AsPbkKBmK5EVJBHte13PESjsEQmxW31Sba6I
         Ios8m4ReeflnHqaCkQZD1B9Xce+EMAxYIJbxmWQWF3N3A6xgA5JqnT7e6l7gmwnTawPD
         ZGyCgF7e+I+8ko+zYOjBLIcMxAY4LcKCtHZjXRvoC0Vg6svJYLkh7nBIVqlUJ2VJDV/D
         wsMQvLHlebVhiFarYXXMsT2OiohgIQh76NAUPeUG9frki99pjOgyTXqmwooHNvmNk0xn
         6D7lGzBz0DcXANNV08wsTbtN0YfVijG8xg+gNw22Sl/8kKYaK/XDazXakdKfNv2XdsE8
         UGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383385; x=1796988185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=SJC5vPlRf7nxEGOsXFGzpE0vCtPdrPUd6B3ungo8ZujjeHlIcFmO3EYCZQtcNhDwDx
         WwjjOum+EZUB7ZazbVdibkrofhN7pB+/dB4HpO0YD9j07tfKMtWTKInUefSZZFJSs8Dr
         yGAdEvhRSHaS0FIJVfzyLpncwlviS6U9Px0ppJx6tUE/753C4piHnqEB121TJrj9lNjR
         bhCk4HMh9Km8zRVZszKAbS7VAPEpWuobYhuZN4Emx1wL9VnO6Qu8a7ejccFO0em9HC0S
         tUh/MlD7eyagoBfIhaR+oyY2eB5gF19Xjc/TjzeP9w2ttPWdbngyeEKCaM6s/s+Zc7B1
         Qr9w==
X-Forwarded-Encrypted: i=1; AL+hErG96fg6nNixHPNq9l+M70GBDgSmsalg77NRqS0C66aEt+qfKfpF4WO3sPYVKMFFSaWk2UcE6xSbxG1wWbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVwR1aJDPz8xIOdRuwei1pkzpriTkpuA9T/4HGZ/Us0/TY50Bu
	5rs5VacbsX9QOPk2YPirm+dmvhRY9kvGhOb/0mG9JBOLgFfWmbw2F9Z5
X-Gm-Gg: AZFdTZcdoirO8dAMNiDr5fSc7ZmQ/qWz4ag9bm57ia958S2TSfGLdabAMz/fWQPePjL
	JymCI2fMtZzOlf10LBDJEgKtiV00rHbikT4Gs4/Lfz34LEzMtFW2nPzO9tWY3RrqY3Rn9Uj+r9t
	TeypnuaOdz54eL269sZZjZNoJQfi5TOENHH0rvtBGs/uxvKtaBPeGXbRt5vVwF1v1y9G93jGXV4
	Vao1tKTq/4KvwCRZW2IGXGMNFKSH+7Kwpk/sUs9kNv38Q0Pj/8TuFDtY+UtQYRyrFZhx0th5N7K
	L+DDlJtl6HXHvPsO27kbIkG/kMD/+HvPSWPLYmVOTHEyM93JX8SSqCZwFlgNeRAEyAAhCK0Vv2c
	D2gPNYRyGJCxzctNMTdp37MPMPJyNos8nWL+Foyu4wAOo/6zsoGRWYfLSAVZ0ZIIo44Tlrtv67p
	eAv+gcsDhrwMPU9zfK4Jv2Tt3PK9dPbIutPQgZUfC/Kqq/D3a5jlc+WeslM/3AelfMHN72yB7PC
	JDCS/4dBUOiYt6XVUSza0oDYjCpJiRTq2GJ/jPyjjXVz7TqRLk21Pt0Py2hy6pJqPRdMvVMNJ49
	pOYtIVDd3hfo553Q+DYncnFEo48ssSUR4yD4p1UelST4GEYDKfYGnG58kw1CRTJZ39HYkpc5dTH
	yK0by6N30oZeAKP6RZosAZgzqkl+LSJ25+U8ZTXOrQs+enqgSGbRpGiOEumaHigaOVQ==
X-Received: by 2002:a17:90b:5346:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b5e065799dmr1611726a91.49.1796383384731;
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:09 +0700
Message-ID: <20261204112220.63695-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in the Tegra drivers and drop
the corresponding remove callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (11):
  ASoC: tegra: asrc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()

 sound/soc/tegra/tegra186_asrc.c  | 12 ++++--------
 sound/soc/tegra/tegra186_dspk.c  | 12 ++++--------
 sound/soc/tegra/tegra210_adx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ahub.c  | 16 +++++-----------
 sound/soc/tegra/tegra210_amx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_dmic.c  | 12 ++++--------
 sound/soc/tegra/tegra210_i2s.c   | 12 ++++--------
 sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
 sound/soc/tegra/tegra210_mvc.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ope.c   | 12 ++++--------
 sound/soc/tegra/tegra210_sfc.c   | 12 ++++--------
 11 files changed, 45 insertions(+), 91 deletions(-)

-- 
2.43.0

