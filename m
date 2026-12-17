Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536326;
	b=N5Rk03mwvkAJkUKx6gw8xY5yGUVMcv3/zfTH23KmNW2XM8NqXyghBDGpsDlHcmZNm66L
	 BCl7Ut0a/v24K7duLaACahLxbmFwDAKZEN6UJm2UEWOzrzLMQXrCr8lNFBOiiVEoo/b+s
	 ZgFZFDnhw+fh4sw9QuEVQ8ZXKlEjZ2/0tlo9Uj51y5H8PMB1LtJzy9ySD/WZEDpmCc6qJ
	 fgR2tHIL8VFDyobOn4TQZWiJ4dnyk9lKBgZqjQAyYgc7eIgMDAXytcPKvWE69kTXRI1V3
	 8ZpJ5X3v3jPZtDutbVUpFqn5q/zmH78pJadelnhKRuyva0/J7HW8o0jjADJb8LQ6Teg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
	b=nLYqXreoO6WHJ5mCCDMAzlcXmXmXtuMQIKiB5m+FwnpQN8wzUGSmWLtRa7rB6fMwtu3b
	 hUKWMgoMRDWV/CIxvAejbwUms02hfSDeLjze0g8zAeT8p+t4jWfzxAfpPmDmiTcsnIWOZ
	 ozFHFXhWFa8nyQFTZD1UtS8PZbD3+YOYlzZTVUFOm3TdqfPwZbI7XD63YC5FkNlhIRWhF
	 LRVr81ssvvAjZaH7Dc5m4frcUkoU10MvlQw4wAHhNdnSgQ/Q1QtkLemM//t2AgtGxa38F
	 2wVZLOzUYVBpCzPFP7KlGTcqsoe04oAdEc2YHfhjXI1vHg2ZJK8QiOwhefENB/74G5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIa7V99Y;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFA2606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIa7V99Y
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5690bc00e9so204279466b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536325; x=1798141125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=hIa7V99YfnFIfffK94EP2onCy+MoZBDQUM2WwVpRuvrvdKcBpWu6f/xe3DSJp5orjt
         wS8c3YlUNHElZ71lVrFcx+vkzKgP8/BMzIkY/RJiDC2fsxNdadWhm8EfDl1FHCmIE0ha
         uRhD3uZHDx2lH4E/g78aGvWh8PkcW5KWR9pCQnzCQAGLDKrkswwWNUVrBRALzbkGSb40
         aTBq8gd7jVm8emxlFb4qD3+qL6MtVhqCIWYQSMo5+U/6Qf5A1IYMGmX1K6vY2h8m/uZN
         KppHMHPQNefLzAI4U98tK28tsOMYm+i4JHietbcFtWECbMaLUy0copowZkhEMj2UVSi+
         zUhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536325; x=1798141125;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=vypFTXZD5UVMHZ4PThnsCkdovr9mmgmXXxJD+k+Sn0eQWS8BH6Z30PRg9U3qhD3GHM
         Ko0T316e3IseyUh/obJZmh97kLX/I+kuHVaQ0O7kIyqY4VXJMU33oWTgcVy22Y/Jx6Vj
         Tq02Hz+kf1qYwJkjwXAb2zIvhsgZrYsHMkk6oRA6zGNSxNGxfKGAfLf2OpFXpY1JKFLY
         xHQKUxv8fCS2cCO3TkOewvU5/jlPF92q3Kp84Poz9GeZ3hFjlzDR2QAO1F3VjTa8uF3x
         Q3GVWY3rUJ2Dn3lmGM1/6jTj+QcHnmAaAFJp89Ebn8UKlPkWNAyIE8j3K6giJxOUK5JI
         dnwA==
X-Forwarded-Encrypted: i=1; AL+hErFqm8wid0poga5lyjYDYDlwTkIcoL0Js0IyfSjYSqei/UwAWlHtQtNoFSWp6PZuiUVZb0d4LDrChR4JykA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCS4Mj9unadQ/4TPvMEIHgrsLaDbiBI3xKV3chnFpP9jFDVH1k
	5bcyCgMCro93X4teq52KMXe33/0baCFUyPDv9mhKC2jyj+DIqMP+pwaG
X-Gm-Gg: AZFdTZel5CgUP1wbhUrqeKzzea7bsQA2PzQyRpl8ubErmDfuMH/giB25Ni6fxMyhp8K
	1hCmj75UzM+E7j98QLOjlChxvBemEfHjrvczogSwiAiiy4e5Iplw2HiTeojR/l7JbXrXXLtS0fo
	CD8j+TNmM6enziARaSddNGnbph2N7JPXZ294wkrqPwBu/9nG/Up5Cecb3+eNcBcB/RWEvyzpp+p
	DtuZrHwBx7BwzA7dQZcHY960b8r4on9a37R39A6L92++DI5jXPROScYBSdILFb/SZBzHj8j1azN
	tw8o50JNtWs96G0I92a3KuNlr87z8+Z/GNfbCYg4vLM6ENHOpVhp4nLF5q8Xp/FF9cHEgAaQNhr
	guOu728OHxgaCm1IFbdq60GIPzWyj52NpxEtqT7+Nfkt+//JsWRWNqCRCUbLL1TAM1971n+Hf22
	0W3KS66kHGNKZDVj/Uzn9oALWq2/Lv0UdJ07GNTiffniZjgFgKP4kGGuTrCazEoZSrzoOHFDlW5
	u70HkcCMYQxZlFsRz1KbfeJHan04kEdOqlRuBuk9blehfgwn0KuveUObNDsFiicYOiAlZCBY35l
	xshtiqPLpLL9HvCc9BpCRJ8rWDEyzSIRZ5kTLVFyYC0jWCQO1VkIS82iimFgArhAQ8FBdNVDD68
	2EhTQoZmhGpy7yOmNDOGc46R7JKh9RSI=
X-Received: by 2002:a17:906:478e:b0:c55:8652:d12c with SMTP id a640c23a62f3a-c56a37b9358mr194249366b.9.1797536324573;
        Thu, 17 Dec 2026 11:38:44 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm205512066b.9.2026.12.17.11.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:44 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v2 1/2] drm/amd/display: Apply requested TxFFE level right away in FRL training
Date: Thu, 17 Dec 2026 20:38:41 +0100
Message-ID: <20261217193842.1626986-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
References: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the sink requests the next TxFFE level (LTP request 0xE) in LTS:3,
hdmi_frl_perform_link_training() increments current_FFE, but the next
poll programs a non-zero level only if FLT_update is set again by then.
The driver has just cleared FLT_update, so the PHY mostly stays at
level 0 while the sink keeps asking and current_FFE keeps advancing.

A Samsung QE65Q80T (2020) needs one TxFFE step at 10 Gbps x 4, so its
link mostly ends up at 6 Gbps x 3.

Program the requested level as soon as the request is read, as
hdmi_frl_poll_status_flag() already does, and drop the deferred
programming.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../display/dc/link/protocols/link_hdmi_frl.c | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174..e9f002f51 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -640,26 +640,6 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 				prev_flt_update = scdc_update.fields.FLT_UPDATE;
 			}
 
-			/*Set TxFFE = TxFFE0*/
-			/*Program FFE_Levels - scdc_config has this field at 0 */
-			if (override_FFE) {
-				if (current_FFE == 0)
-					dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-							test_req.fields.TXFFE_DEEMPHASIS,
-							test_req.fields.TXFFE_PRESHOOT,
-							test_req.fields.TXFFE_NOFFE,
-							link_settings);
-				else {
-					if (scdc_update.fields.FLT_UPDATE)
-						dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-								test_req.fields.TXFFE_DEEMPHASIS,
-								test_req.fields.TXFFE_PRESHOOT,
-								test_req.fields.TXFFE_NOFFE,
-								link_settings);
-				}
-				FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
-				override_FFE = false;
-			}
 			if (scdc_update.fields.FLT_UPDATE) {
 				offset = HDMI_SCDC_LTP_REQ;
 				link_query_ddc_data(ddc_service, slave_address,
@@ -749,6 +729,16 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 					ln1_pattern = pre_ln1_pattern;
 					ln2_pattern = pre_ln2_pattern;
 					ln3_pattern = pre_ln3_pattern;
+
+					/* Program the requested level now */
+					dio_link_enc->funcs->prog_eq_setting(
+						dio_link_enc, current_FFE,
+						test_req.fields.TXFFE_DEEMPHASIS,
+						test_req.fields.TXFFE_PRESHOOT,
+						test_req.fields.TXFFE_NOFFE,
+						link_settings);
+					FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
+					override_FFE = false;
 				}
 
 				FRL_INFO("FRL LINK TRAINING:  Setting Training Pattern [ln0,ln1,ln2,ln3] = [%d,%d,%d,%d].\n",
-- 
2.56.1

