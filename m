Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665621;
	b=WXA+8VxKBZFRX9+RCLn7fyxrSViNMt4hZZPXYb90Tk/GUnqw7XpiF4sfzrFkOJuIAtnx
	 +UHuC3QrtYFbqd6zhnvE8BMo3c4qoZfnQMF0bTFCOQk4D9A0wcBelpf6krE1mNUDoiWOB
	 ntjzTSPlciisXZcBlXrMBLm+X8lzC61hpLjKYVUwfs/lRG1MK36PRgVU6Q4nPGDQGC5aQ
	 Qtf6yuv7UrZpR2lg0WxfffEgxSedrUP46H6LvxIQ9BplwUEaQ3Tj2ap/cL0HLtL4VmgE1
	 A6icWaJ1WkuYH4nLbKLQ/JWaZ31TIbatNHSrWTskT0nm/KCx+By8ZYixy6z1rcP8GNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665621;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=WhN7siZwibFeHpF2j4c+lN+FSvS2c5VvkPauekrAJcg=;
	b=etiSvDB5hnw07ZzebWh1iqVhCR81qFbUpOKItHeIUX1UHsGVDAFC7vISuHyehRqspTjM
	 ZlkwUOnYwBtCS3VP0L51MMP54UAr6qKmtZGsJNhC4378bzYV3pERG3PVVj0fnDfHAvblf
	 BJYyIeH/DW1XFGC02nFQg/MPmizR6N0QdHkcH2B0D1ZhkcF32n2w1u/jYm01NuYJcvnYK
	 pFyfu7hyV9bbBFnoQ7eDRIKnJbJnjS7kkE4dpcRV9uoEVJX7XzMt8NhpdG7APWVKdUDNl
	 SwtsawNfArurwe6eKhtR1H3Rba4wpe6MQ2jFElljlge5ph+AUeBLV/DBPdmJxoT1YkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b="sdOW/X6S";
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E0606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=sdOW/X6S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665610;
	bh=WhN7siZwibFeHpF2j4c+lN+FSvS2c5VvkPauekrAJcg=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=sdOW/X6S7at+7WjMUbJvzaNSs8z/SslRQ4HgD3wnSDIUjkpsO3sy41qr/DAypMQQ8
	 5WIBWnSY6limrva6V3sSvti0q4rgjGXcwu7WbZp6E1BHesL/ds5wD0tYbzA4O4rcQd
	 TxU3AFkkFDsMKdnQzuCKwTo50CK9TOjuP9n1t4eo=
X-QQ-mid: esmtpgz14t1797665609t6c0f0dee
X-QQ-Originating-IP: kdUO7vrEnnSE7PQcE7msGVtx9YGRIRAzB8Zn2EH2Qmo=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8076764135765386460
From: Chaoyi Chen <kernel@airkyi.com>
Subject: [PATCH v2 0/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
Date: Sat, 19 Dec 2026 15:33:18 +0800
Message-Id: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2hpaBYIr/sOwkOnUjg/atNhoC
 P9uwbWbSU7uvWdmiBSYIpyKGQIljuzGDGpXANrLeCXBOjOoUtVSyUok55VAS3gXGh/5mGNlhqH
 BsiXIKx/I8Hsznvsfx9dwI5xWzdqwHCcXPtvLJNfef3uSQgo0NbaNlgfdqi64nKFlH/fontAvy
 /IFQ2NbgMUAAAA=
X-Change-ID: 20261215-vop2-check-dclk-df45fbb7c09e
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NF4WHNQQ4cIEt1heqbin4uB99wHUa1e6vRgYRFi2N2RceYlm0FwSUuim
	FjTIud4c2glj2YbOcQWybIqEd6ZEHmps62i+trUyYX4ty9NwYSJ0RpMWUWmPo17qBi2JhlV
	xQYlpWmpA1Qrln9Zs+Q7PSxIem8mGVuvrRNEyj3bTW9nTc13Sw/693536oG3UY2uNxFVPKL
	xKWw7yCf4WUAybaAqARkOhmweoy9GU9F5MmZ9V7f7xBht4KmjxeoRj/epf3nFit4H9hciey
	PrJNRbYS8CL5Zk5oDIkq6d84wtU/GGHh7akO9hHbHiBC3wbJfGVJ1Wz2m4YSUF+dSbsD8z3
	MOgUrnMRdiHMlQEi4VxLf0c5lKKKtX2vnwG4oPya9uUQgKwA6tVMntMz8cr+JggDG/5/VR5
	vjTmaHPUf6M7zvQnGIYjvkDmywRRIGEBMSy9fM/64krkR9JcRq27o/d3mh1JpcPUN4thiLr
	6AgAwNl5GZqwlWewFKCU3UiLsS/kcz21IAnvWP2dsFPYqUI60krBzsSgAy85hlInLdV29jy
	TD0MZfJ1F1YkEfTxqD7S5SCsiDZ+jOZuRxUomhooLRn7GqPju/v6qO7iIlp+w9lgxoc5qcN
	Y66tIuXmteI9IbNf/sCuj7+ggUrxFq3pRNJ0KGRWjerb/bd1KuYQfhv+uTlMxK2DVuWEX9N
	V8qICgK5k8NGHuJxNgdB2fkSNOQ7THNuCQ18VTF3MdHzK1JnT7WmlCJjEoBbrYMIQO9U7XP
	5sKa0UlMygqniF8LqH9jpBgJmiJRhkgpVLdP44LbyTwFd5micb127Hbo4lBCBTKoSiKRXaA
	2R8o58Yk9LHFQ63NaLsHbLry2HktrBe6VZ6PVzeD3g6hqPsvOH6662DAc9OGYU+RuZsTgl6
	5Q2WR1rt6BK6RKMDF9OBl32VVn2a2ft0EDOUn88HNCaY4cqkOi7NdW3dWBuLSVec6Oe22al
	HEWceiVeG6eWd7SF6vWEDGwxvr0DavsBIIUaCiCotmxt7gdTuKVjNsZFvS/8tPn56ITuhBW
	HUfys/AGHpqkV1VOnIFFxwtbAics/FW74nWj8ff7G0xDqIk5nc
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

HDMI and DP generally require an accurate pixel clock, otherwise it
may cause display glitches.

Let's check it in vop2_crtc_atomic_check().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Changes in v2:
- Relax the frequency tolerance to 0.5%(Alexey).
- Try to get real frequency of dclk(sashiko).
- Use drm_dbg() instead of drm_warn()(sashiko).
- Link to v1: https://patch.msgid.link/20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com

---
Chaoyi Chen (3):
      drm/rockchip: vop2: Add get_dclk_rate callback
      drm/rockchip: vop2: Extract HDMI PHY PLL parent selection helper
      drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 103 ++++++++++++++++++++++-----
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |   2 +
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c |  44 ++++++++++--
 3 files changed, 128 insertions(+), 21 deletions(-)
---
base-commit: a9083f011185065cf8a5118ee16750175cf130a3
change-id: 20261215-vop2-check-dclk-df45fbb7c09e

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

