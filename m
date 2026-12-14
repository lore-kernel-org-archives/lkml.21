Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270304;
	b=sVpDu2px7n2p/rw3x8bY51DwI7eIF1DA6yIwzy8BjClnUxYQvMbRqlrQurjIf6jbYvWz
	 BjZ9OyYMsvq9Q8OXD5fWLy1Q60WLwa/zoygPwIGuwrUFV1ovFp5whkJRtAqemnAr+4zfS
	 8Jynj63iHka1qOP1TytD5OdZWp08UEAu7KwKIqDiKElKGCePltqCzc69SX2A3hjn8uC/1
	 Jm/Z+MfoZ9n26qUAGKxE2TV8eY89o+WxekiQ3KUXtw+6RhISmszQcTOsxD45c2GQsw/m6
	 t6TNnuNDyRD4DPR84vHpDpDjQ8XCqQnnV4ImCxIM8z+iq2zibIprf0epHVTZIS9FoBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
	b=R4XLEWBE68twYiKo2YU8tIGC8Q9lledKQfkOEVzxpcBuV+1/xTfO9xGKsa9veVbvWKo0
	 D5s9QmqRPT2hz8V3HIExcZfglFxpyO0Gc9KfUpAqcoQ7pOuLr1XLhL3YzP7GHdSlHvNF2
	 jshhqNfmQUyDsY/cFW507Pjwd4IN4sVrKMoszVNOpSYcDyl62TPpEcfEdXQmAMGDcOtG2
	 gDUAfglsIfwUREV3rTq37S2GC8DWYz+/lrTFWpu7u+eEDLy72r/hO/4TprUHTSFeB5e+t
	 ChEhOP/eiL0m11BAkfqd7c6Tx8ar70NdLFxf/P5bIZYhzk475prR+L//Zwd4Xg/9IGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Up4db46W;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DD2606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DD2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Up4db46W
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2398472f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797270301; x=1797875101; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
        b=Up4db46WY0Zv/zDqIYUQtusHpqF/rG/eAk/blsoDYbHqnPxjpYB3CjR0NOeTmFbPb3
         r7jvXWO4EN6zGl7OhkzdFhXPeYRK2sieIfn8GrNOTKlDoLmWMgAg6iS8b0dTFHA0y4Gm
         XBdMD7dylUoRPuuxRHBOji4kiy/Wi8EEX/NMHs+VmMK5s1uS+Hazxlgr/7XjMBYFUWAW
         ul4S5okXI2mp7H5uVi7YQenZQVcAvQoqPLLKPZcNVrUKSwUIhfzTZ+H7Mbh6ImAYyZhZ
         mRmTZwkrdUF1ch6E67rrHWnj/KgFEnXisZYG2nDbihvgBKjKmB4jZI0Ftgf5TgA9vxbJ
         xiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270301; x=1797875101;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
        b=lL+9oBEVJytt8dEC+1lyUTxVZpii9Z9bL+2GWhzSn6VGC05g2Vi+t1PMxkFmz8CStQ
         qEMlC76YEkvLEgixpi9bFDCwzwtx/8Hh/4PSLGVFko5FoVJULoXQdOh7KwbGyVNoPYK2
         cSlLK0Fy839s2ytGt+4yEAnS5ZIGwo/ppnCrghfauid8QNqQ47+FFcEZqSc/DEQ4qfaf
         8H1G2sbNlIu9QhXecPmlA+kt0jlj5Ev5hEZAPPCChZ+3P8sIl9mJ3mmRwiF/Id9Kh6VS
         KT/58frefLIJ9sCmtqNJlLwoF5LhIf8iIxSBK5mGjol3NhkcO9dzt9Vxel6tt2AB1SPH
         ZXJg==
X-Forwarded-Encrypted: i=1; AL+hErHK+2W2QDQiZWuFxHmjqQ3lsS1OpJJ00XR1OqTLsb78E5vxYF0Ui1a/uuhDZmTYPVzwFouVmTPUqDJmpLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5v2u076FfUMf9KhaPnmxQZcJHP2x/8nj79guuvN0xhcChlzy5
	O05ryMyQ3/6us8AFB1TNp0JGBClHkuks1dreYlN8iZlAhnXz5l55hBzcWecR+Jd7zQg=
X-Gm-Gg: AZFdTZc/rtn2H3Er5VIwob5a8U8aCrUhqgP3yYR90pllRFC4esedqZT6p2Za4ZZUbPc
	0uT0GgbWWxy4ZtbwWsdaFZf59e+PUwn+gYSISUsFkEjVrXoFwaRek//lTb+V2dxU0ltiCmYFRaw
	ODNbn+PdgE5MRZRBeQF1YNXioNhyhcR9EnevGWIjmiyIq4m+upGczBSyYBbn/4YCaLdGNcJ5abT
	azsmfOWXvAwEbfLseoWSKdcOhiaMSFQKU2/mmGeKf9HvXYVbvYyVsE1Z4+20kQI99rXm9hffxd3
	BBjdz4x5+WY9rlrg/B56YKY5NdCIwkAhH7xJ0EKzowhQfKTmAyROT3pEDNCtghhxCnr0Bkslu20
	lP5fUBtIOh2ZIjXex5S+I2f/9IxQhX/eU+SOW5xp2LSthH6Htqtdna8FxeYbB8w1gAIiBqHdGk+
	w7ylWtqfRAzXSV8HylkPO0fZH7K/LH0G1FZTwlEhO/XVrt0lPSKRVimgM3v93+QQaBFIUSUoTH/
	GcaayWdSCXk5Bj4Htq/DE7I0ny348BFIqQ9ibRQDGZECE9WSp9GKEcYhH3Lqf5YwdRqXCJLCTPU
	LtEi+karZFySXb5atttTDkBHpb5Fcb1hZYapDqoJUVist5rDyU5uv3//cRpbiMIhD/Z8LOPJMQ=
	=
X-Received: by 2002:a05:6000:2482:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e55823f432mr11194808f8f.27.1797270300928;
        Mon, 14 Dec 2026 09:45:00 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10631923f8f.40.2026.12.14.09.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:45:00 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v5 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Mon, 14 Dec 2026 18:44:56 +0100
Message-Id: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABgrIGsC/33OQW7DIBAF0KtErEs1DBhIV71HlQUmQ0LrmAhcl
 Cry3YvTRVNF7vJLf96fKyuUIxX2srmyTDWWmMYWuqcN80c3HojHfcsMAbUQQvIpnaPn5WR1B5w
 G5H74KNxr74JCabwzrN2eM4V4ublvu59cPvt38tOCLY1jLFPKX7fhKpbePxtVcOCdsDJo5/pt8
 K9DHF1Ozykf2OJXvBNQrXxZsTEWrFYKCD1sHxj5yyDYNUY2BlSPIMk52tsHRt0xAtYY1RgdtHH
 kyYExf5h5nr8Br3WY6p0BAAA=
X-Change-ID: 20261113-topic-sm8650-el2-clks-c6caf4237ca7
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4312;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=fbq8zZNKuIztxSWGZRDxpZwamDAlT8PTdAoY4M7ovGQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrICsau+6y4sOM6C/5qWvwIi2N3dxVQVLAWgzpX3ds
 XvdOCp2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayArGgAKCRB33NvayMhJ0WFaD/
 9a/HAUI4pyHve2GS2gpUEvN7Lx8lVIwiTpcojdwa3ws6HNBDlyT7PMA7e6xkR3mDaaDdbcLl2WUxaI
 SOrV8Cy+zcPS4iPXhkoY2QYGjniUgmmQJLws18yvZ+ZILY/U6scJO+WKgqB9QNj9iRQn8rEPEVshRm
 k11NZN/Cf77Nwix4EyJvJh39zRVrl51qx9/NISh97FuvblaetkLbPC/yiPEwUDTxpFD1tkff5V6IC8
 1M5xXKu7KXa7Lxcbe7uzeYzWdlIXxr3SAX1LIqjBvTcmCVOVyfhazVyAvt3BObpjXbyAG/AqIdaFer
 SMbgrBYZaHPH9QCr888YTpraDGm0XCpGIlwrQlvWPjMSj5QKppIs5i5TfIGu+nW6V6tEGZr6I1o8NB
 1h76DzZJVbFgsfB2Vftyk2WeOzbW81uyMkXClN6AsG7WkF5QuUb0YfU9LydcoV20h4T/9XNhGS3ly9
 gQj7hJdXbv+s4zr80hOjXc8SLIq2GHQsE4G33QMIqoLnBrLOsFbUIal73XrsSOve8jGh9X5Gr1gq2r
 xw5aYcVXkMgQw0koIaqhP6JkjUZukgo0+8vA0ooCPwtqVIuIjEJ8hg4HzhBFXY31+Yd1JbMESNtLgH
 ako77XR5pfoohlKq0tDHsEK3kU5EPOPDgAMiBO8FDgbgLX5nixcmWEyw6WGQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the LPASS clocks (MI2S bit clocks,
codec macro MCLKs, LPM memory clocks) must be controlled by Linux.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v5:
- Bindings: move power-domains to the top-level required list
- Update the copyright, drop unneeded includes
- Rename the shared pm ops to lpass_cc_sm8650_pm_ops
- Use platform_register_drivers() and module_init()
- Depend on PM for pm_clk
- Link to v4: https://patch.msgid.link/20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org

Changes in v4:
- Bindings:
 - drop the clocks descriptions and add minItems/maxItems in the if blocks
 - add the audio CC "tx_mclk" input
 - add power-domains on the AON CC
 - disallow #power-domain-cells for the core & audio CC
 - renumber clock ids from 0 without holes
- Parent the TX MCLK branches to the AON TX CDIV through the "tx_mclk" DT clock input
- Parent the codec mem branches to the "iface" DT clock input instead of referencing the AON CC hw
- Fix the DIG PLL odd post-divider encoding (div - 1)
- set up pm_clk before runtime PM, propagate iface clock errors
- Add a TOFIX comment about the prepare_lock vs pm_clk deadlock
- Now AON CC has a power domain, so enabling the GDSC power the power domain, iface clock is not needed for the GDSC to power up
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org

Changes in v3:
- Moved the clk-names and top and only added minItems/maxItems in the if blocks
- Fixed clk driver commit message
- Fixed lpass_aon_cc_main_rcg_clk_src table
- Fixed lpass_audio_cc_tx_mclk_wsa_clk/lpass_audio_cc_tx_mclk_rx_clk/lpass_audio_cc_tx_mclk_wsa2_clk parent
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-clks-v2-0-8086440e2c09@linaro.org

Changes in v2:
- Fix qcom,sm8650-lpasscorecc.yaml example
- Correct lpass_aon_cc_ext_if1_clk_src parent map
- Add freq_tbl to lpass_aon_cc_main_rcg_clk_src
- Drop comments
- Drop useless lpass_aon_cc_tx_mclk_clk forward declaration
- Add common probe for  lpass_audio & lpass_aon
- Use correct PM macro
- Use pm_ptr()
- Unregister aon_cc if audio_cc fails to register
- Fix corecc pll user_ctl_val and ops
- Fix parent data index
- Drop pm for lpasscorecc-sm8650
- Unregister lpass_hm if lpass_core fails to register
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers
      clk: qcom: add SM8650 LPASS core & audio clock controllers

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 170 +++++
 drivers/clk/qcom/Kconfig                           |  13 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 762 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 504 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1527 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

