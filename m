Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699567;
	b=IznAU5ZAp3nIaOnID66Un5jVTz6QNXPQJDT4GlZR4uRKbsxa8OQc0y75XGOARJnlzhrc
	 HTUcSh05Xp52wAtuVfbkpSUL6YkjdT4hGda08gwvZBiKlWd4PW6ADbK/tAgBEQykFKkGx
	 0SmYlhGnRvgfySmkUKd9OQSk8cpKCk/o1c0nxN3mecnk6MbfnIR3412gApi0ttO/jE3uz
	 zygCUiMJuUop2phf5KJM63QZnW/VkCIvG7rNECWrxcMXEy/q3nkw5AXCw2cUeOeCP+tuS
	 NnfrygJiOgoYdnGQsVjlAzd9HW95Udg/uoQj3Fg5DZLmBry9Yyd45PBQzrvLfYHaNKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699567;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=tTGPDFCaYI3XchewSCXZibuP0Z1TtJ4+GH0DKVBONmE=;
	b=raHDcfiVWRN9TAgFcYPuierYour1jpT3Uwpxcygs9hsfnvoGhrYFYvyWyJdThagcpBTW
	 42yw32vLjpdBE+4Jrx3lB2t0dh+Mz9hsubSkMHYwLz1BJjXErPWXN1/qD4FRkVBsedLWH
	 2YT2TN8Y5ckNP8lWRFfVN97HSnmPU9mpBg29hrZRdgl7PhneneQ0e6q29QWOaK5TW/ehz
	 klh10de1zEizrSIYwWsk8qctPv5j2cp8XuE6xWRG+4tNrwAWSkIy9axK+0v61nliDZN15
	 1fhRtzP8zx8sr0jVJ2Vuf3JxfOxkTUcNJBlst26r9/I97zWBsY2cvv0Mbb3pKJPYjMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD7460A260D;
	Thu, 31 Dec 2026 06:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD7460A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699514t94f98207
X-QQ-Originating-IP: oPBmeWYKwcnIyrLXHRbSeAVGDTePm3qXftDTornzmOM=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:45:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14390965779219674362
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:34 +0800
Subject: [PATCH v2 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa
 rCore-Q8280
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
Message-Id: <20261231-b4-ps786-dts-v2-5-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=sophon@radxa.com;
 h=from:subject:message-id; bh=K3uodKk4SUL6WPo8V1W7qS+TwYuuASj6S1S8wtpdfps=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmP5+c+XFKM/J32u4vv+8t+aW1+cWLzWz/0z/GnZjKz
 30/RIjlXUcpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICJ1Okx/E+eFcUced3XaePj
 2SGB1VJVc3yuSUu88flRvCnnSodPjRIjw7y5RlNe3qsQivt8OUlYOHXzIkX1z22+xzzDhPQCE5u
 6+AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OezpMYl8oadHuQFckxPvX/BjTwhY3HlU90Jf5v3YCcPQq8rltHmjuv0q
	Updqu9WDSDg3NqxFJY7WXEZ/G3lV+u3xEbSwTSDqyxmze+eed/pouXnpg1sFv1fe1iBnOrr
	Q54cUDs7oED/duUUIaq1JRYMKmjMiu+CZYpTYn8tPv3mnLIwoh9yCa+xHDBe5wz9D7DlxUE
	zk+v9PrD80iwFHrm4PFkcOWspGijivIyXlHO/sEOoUdFTW89tBm2ZiR7ieIlmF9b5wjUCQ7
	ZdTXY45A80kHLEE4Y4OmKKWVLVVWZbi7v3frF8MF/CuI4p0f8QiERqKUwWyxrhk5fukfdiV
	EZuxzWDL+dGvxvtcF/1NQzvj/tsUrLoy7aUgnHAfhEJlg1PBDf3HYRuwtZQopHDAFlcvAST
	FgLMtQHuM4FbYMhUwW9YXrZlRvlxSl4lYJN6sxyUi7X9gXXS5f10GkD66fH3/QfEmzNAxKo
	RR1jNc3+ElDu/rrWDJOeoIN6YwqN42zRSDZGzzgC5pLnbNExvs/JRpePOOp+WPxGQi1ykQJ
	sO5/cVYfXKlnBZbDv14Kng+WgwEUxzO7Jqp1+7rFIsWqKG7w/j+ejrNWuti6E7bxNOCy3kt
	8AeKQWofNL3Qcuxa3lNcC7ippwQ1UH/K1LWS0ZUTw02fWDc420D3YbBQNR3l3hZco8fK7oK
	KpTrI99mqAr9pMPqrX+mwVKOiVeCqK0s0vk1axA+pNz90u9KFmb1outJp1n6VPuq3zzMzVq
	bjtl+rVzU3nGjfxQ8oaNn/HqrA+EU7/BdS+JI/VaZGwiq71oCbdQI8xSmlW9MGtTmOPh/hE
	Q+wBOhFo3culFcijetNVyi7+N2/utShyIBJH7VyPFiQOFazipZd4V5jOgUnK1NFxnkk91QB
	Ax9b1uZYGVBqawMiJla53f8zDQh548Hfmfk6DwZFltTbnHlRSDpl6axm+B9YRnAFk4xGk7T
	sZpnrLDeiEx1SiV538IagbOgOY7BnZ+nvzt1EXK2qJB45IkOwgyWuo7UZyl9EQSkMsMcT1i
	AkoACA9Pxy6lF8ysg7a6cKUZOwHvXvfYXHg2PRrezshVCewBfdNH1dinagjtY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Boards based on the Radxa rCore-Q8280 use the Qualcomm UEFI secure
application to access EFI variables. Add the module compatible to the
QSEECOM allowlist so that the uefisecapp client can register its
efivars backend on the DragonStation 6 and other carriers.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..862db6779093 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2273,6 +2273,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
 	{ .compatible = "radxa,dragon-q6a" },
+	{ .compatible = "radxa,rcore-q8280" },
 	{ .compatible = "samsung,galaxy-book4-edge" },
 	{ }
 };

-- 
2.56.1

