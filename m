Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585505;
	b=UZUmXq0VWj9ljB2dUQ5VYJ61Q1Ib9nIGTdJqMtWa17C6zvu/FgspF/i1TlgXANx5o6Nb
	 +mepRDK1xX3N5dk6K2PGulEeKYJWhKtYLgnpucUR4QLSOf1i0QaaTLMuXh/9/9rw1l6E9
	 HP0D1o82qw9JZAlpwwb+iXxUAY2C9y7GuDkBiFj4gyFjsmuMKpZf1Sf6suF2F7QT6r7xI
	 +jRsi/LY2NiAAt36m46YbNUcMlWMfjpaUBnpoI84I1jpXGPvTK8cUkDYn6M6YxyRYsiZ4
	 n8zmw6B8TG91Gx0N8fNMBVJdV9x4PZmzIIhYrSjAAZpquObPPRKRV/j2PR+KCq8brDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585505;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dh9slEy7hobJO8cPGs/Cd8ZvVfZ5jV0QxIcEjWeNDc0=;
	b=moHFWC2Bmr7+ISFCI+9TFLUckr8EayYzllFtCqF9i7jSXkYM6ai5siUlo0p+aOKCyKyW
	 ZbNTpJoH5M9kXyUdtlBrLnN/zFdjKNTSYjtqh887fAeAOdCfOwJy7Q8Pb5NNoLvxg9Ci1
	 c2PBCKaFSJIPi4aOn23/necy3i+U1T7K3/R4qMq3zrqlP+Ubr3YhIOg5IW3kUE/m9VZF1
	 lcBZnYp0duZ8iTZsMwMStDGKXcp4K2IdwV3rGgWWYLUuoQvarigUqOtatHg9mRogo330B
	 41yEIqCqbbwUVo43N+UN9fqYIzJC1769V9hohnXnDRNBEj6nRegvnXzVa8YLMX5PINg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN6aqG42;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC4E606A326;
	Sun,  6 Dec 2026 19:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN6aqG42
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585505;
	b=EgMcIoaOxzEJxGiM8klb1iVF7n66PL36a2Go+wN17OI7eqMfcHESSse8JwTlZb7bBbtK
	 m3eqaSA1W0f83OqWGKMQ6tJdEbMxjY0Wg7YDwJ3sHhMqiPCYLROluDrdIneZb8GXbdEPC
	 2DyEg+OH/h0J12+0FZrj1uUPx9D9LhPP3YDElck+fsc9BLIolcIOvbJACndIYabcQoAoE
	 op5MyqeLXKMuCTuqTYn7+kgr6UVlbqpOB7eSJSdXDTCDwKN66OxuZKy0utlkBu0H4vIWo
	 heWvCjlSzdNHzwSZyEz7kThXlYtYLa9InQYztS6GJ6yzCEHnhsat5MVlH5olgPzEVjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585505;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dh9slEy7hobJO8cPGs/Cd8ZvVfZ5jV0QxIcEjWeNDc0=;
	b=m7EsZBwJvYOXVdoaXIXXoLpObL52xjkfNPbhwjZJVhxruKVzM1GsVU2S8uwd4lQUD+9V
	 B/tgGnthp7F93yS3k+H+v3XQQhHCybfd28p0PCCvQTu7JPArj6IqlHNjPfgkxuCoiNKgW
	 dCBhr7/sYH9MfkhAgbE9PdImVceo7KHNLvQm8cOcqdRdMcU1IUrH0OqLvTdntgkcyL6Cr
	 9tYWV/SjVlbjYckQt7XyvZ0XR9RR806lX79Z2FKZJ43KhFuhuIE/z9yBdSx5Z6ge2hbOx
	 AqAuzQ2YeAl23QaAxZKSdasAjUNeHfwLajEwQ0kwZjfMQhqVkIHixsIrvrrtgRPQtSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C80D1F0092B;
	Sun,  6 Dec 2026 19:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585505;
	bh=dh9slEy7hobJO8cPGs/Cd8ZvVfZ5jV0QxIcEjWeNDc0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nN6aqG42vC3yUgxJqbbeEveMwWhhmp0oIEAyZcQ5vpK+mJOWkvvCrr9/86NM7hK29
	 DE7gpJD//VAcZ4ZaZO+89BDipB/D4lrxKKG0wS19ZEZa/snBNU7lMuYPc1hVLnxsZr
	 xLgk+h4tDfCXUKCM42/tXyZHlNbanGxMAOph823NaVN7aOvtfD5lJ54VqjfyRruavC
	 0ZO8xuy2ohVRg+/xtrt7ek5asctyb/4NaErWYTtOtNDlLA1SDym4k/2DawT+oDJ++P
	 DjH/k9rw2XFKVw4FeH1HGOa9MG65x/vP/Mj3Z5cayczzQKd6rBsOYPAOmJIzviBpCb
	 37OW4nHk7gE2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3110750897;
	Sun,  6 Dec 2026 19:31:44 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH net-next 0/3] net: ipa: IPA v4.1 post-review fixups
Date: Sun, 06 Dec 2026 20:31:41 +0100
Message-Id: <20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWOwQ7CIBBEf6XZs5sAMRX9FeOB4mrXRGhZNJiGf
 xf0+DIzL7OBUGISOA0bJHqzcAwN9G4AP7twJ+RrYzDKjNqoEVcfn8iLQ/FWW1VwlQkP/qhp78x
 ktYI2XRLduPy0ZwiUMVDJcPkn8poe5HO39u7MkmP69Ae11i/Y/nkIkQAAAA==
X-Change-ID: 20261206-qcom-ipa-sc8180x-qsb-7c91e4a2b810
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Alex Elder <elder@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585503; l=1474;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=BfXjY5SSWM+horXykaysEZ2QdaGv33shscHg1WwI/OY=;
 b=h96QwPEWow54z1332E36G8tKwA3t5AMEJABJfLDKYTL2cdcHs7XANGeAh6pNrFzyVaHOGr6Wo
 qra68/UTbw2C++IxBWK0Vze0PXUcjpsvzrb6YxqHQl1Ndv3rkY4Vgn3
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Address the remaining review comments from Alex Elder that arrived
shortly before v2 of the SC8180X (IPA v4.1) series (commits 46cc04db0cb0
.. 294cb48bac47) was applied to net-next:

1. Set .max_reads_beats = 120 on IPA_QSB_MASTER_DDR in ipa_data-v4.1.c.
2. Omit the unused IPA_RSRC_GROUP_SRC_UNUSED_2 limit in
   IPA_RESOURCE_TYPE_SRC_HPS_DMARS, expand ipa_mem_local_data[] to the
   multi-line initializer style used across drivers/net/ipa/data/, and
   drop the AP_HEADER comment.
3. Update copyright, field alignment, reserved-bit comments, and
   register-offset ordering in ipa_reg-v4.1.c to match the other
   drivers/net/ipa/reg/ files.

Note: FLAVOR_0 at 0x00000210 is confirmed present on SC8180X hardware;
ipa_endpoint_config() decodes MAX_CONS_PIPES, MAX_PROD_PIPES, and
PROD_LOWEST from it at probe.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Robert Ijtsma (3):
      net: ipa: set DDR max_reads_beats to 120 for IPA v4.1
      net: ipa: clean up IPA v4.1 configuration data style
      net: ipa: clean up IPA v4.1 register definition formatting

 drivers/net/ipa/data/ipa_data-v4.1.c | 175 ++++++++++++++++++++++++++++-------
 drivers/net/ipa/reg/ipa_reg-v4.1.c   |  77 ++++++++-------
 2 files changed, 185 insertions(+), 67 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261206-qcom-ipa-sc8180x-qsb-7c91e4a2b810

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


