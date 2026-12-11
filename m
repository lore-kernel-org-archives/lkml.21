Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994762;
	b=v4tKDx4vTp6hnO5TbUQd3nTfvkQQYOGiCL8ldy/KDwwf0iPCpDoO7bzUmDfHhOHVki/3
	 cvHkegY8jd329bbJGDoZh3iuctQCQFSQpne1dXImF1o7cVFiGOwMURAYkjEAu6G0Hzsoh
	 OO//4ZzMJETWvej+TAbCSfzIk26Nj7l6yyhdRVIe9kZ/+/33hlS3WVSjJpq2o8JrsuS+5
	 W3RSAAHc8BQg2dYuXbRcvkjo9xX4DqD1lq0u4Igdriqba7myECVGEaBAP4qPx3gNALZRG
	 WtjKBhjHoBHkUxCENEzPagcv66fBBzkm7E+O/1iikn97Ly6z0MW5SUG8QkdxVCbVIKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994762;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=qkY3yFe5BWncY2Zgvhh0eLQOGxixm2EGikfR0JLnKFhWwoyUnGxChfne1AjX+8IH6icT
	 0j/NDHZ1WSOeOcwFN2egCOuAv3vuHAHQsZqNFiJRFF8t14zQgXApUsdPoWH4ysfCcB0aO
	 36CNpamdEjDneoPGOa2ET9PIl7clGlXEhuYzlACCF+jSuvZA/PbqATdD8++0XD1R0FulW
	 tvQ2flOWSqiFlcVNNgsTqE6yaVhNNL5HlU8DiXqrrihWAo3RQ5zBpfP0/JAAi2aij6kKK
	 KiylcTBA6IhREaCPF1k5DepRLXJofOaesiWRb2LcbxOEB368cdCqetvy1DoUpQo4H+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kzg3tYLU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BA9606A690;
	Fri, 11 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kzg3tYLU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994762;
	b=TcMntAqz82HVVS456/cWiy7UtL1ceWlrakkON7BqBKbNWGwSJ4qkjpA9vwvWkDbjJsPO
	 kMwmYAW2aLutaNhYp5118SJFwNuJozfYrZribKVaprwjFi6qVyf8qGh40yn7N4FmsbPoT
	 cziaIlTtJTGchA+RJPG2l+J8LE3K/hMfsvwRbxVLwzWUYuF4nwL2jhJ84Db6EdfJtMIRW
	 l53zeJ+cAR+TDMWvWLV8MQSItaeIuq171GbA4tu/VMf7QjAWh1jsBRqCAP8AY45xwW7bT
	 +BbFxLjAW7fT6+1rI+kVk1p9Ey8zoIYOMibtjBJ6z4vmA+HxIbnXH/CVOtNTkjSmIXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=fv8MEg2B2FK/N7LoRrH+EO3z5ta1iUZv+ELy8nmlr4l6v1zw/Pf8gDfgMmiyenYVLbaV
	 fFD7gnHksg42MjJyaceDty+bTCHHNalRlcSwPylkr7P16mF/UYzeDf8TDOoY4lWfC3jnC
	 fbNFBuIQtxnh6Zh98IkaWxzirCWreTWMGRwkQHUgePRpZsSP0wn7+l0GcAV6frcwPJu5t
	 rbW+Oh4+RO/rfF2ddRnbWbmQMV95PHts3egUJcsaqeigbhcU/0qdUcHMPyNB+a58MViWl
	 dkiyEADKKJqCrkySlazYqTsf6cYSb3fBVB+VN3qsoR8QKwHUeY+hOVHNKaJ2zNbpoBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48CC01F00A13;
	Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994762;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kzg3tYLUlVTG+CocIgod3816RxScn1+aXQDPgN1ybbTzBwVRopF0OkL14KIo+lXCV
	 G/+8BU5jOaFZZWXwPJxbZssyWXargeAB7jGvDBEZfOKV2etPOluRXDvWYshLMfVz0g
	 DXXmVek1vKGCFqLWhoqtQKZtpOUgzAffSftQMQ8nU6WrlGovWzoB7xwbjRmPfjn9BL
	 JOQECqXOaLqjbeTxcKHhzVL70nsmsYzIQJe6fzJ07fjaYkoYrYyS8/pPOmi0eGoWou
	 Nc5NhQeVV9NNnrHQBDUqfA4DXSAlNTeiO2iwsm6E2EOAeSqbjXPAt6bditUnzNyMhv
	 rwvsE5KXVHvLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA25352818;
	Fri, 11 Dec 2026 13:12:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:12:40 +0300
Subject: [PATCH net-next v14 3/3] MAINTAINERS: Add CS7542 network engine
 support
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
Message-Id: <20261211-b4-cs7542-ethernet-v14-3-2952383cd640@gmail.com>
References: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
In-Reply-To: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994758; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tAsX2NXLrsoAXUDfKsWxroVnEjUGShzFEi6DA6O7KPE=;
 b=8F77DS+E8e0PN8iG7/+7nLVXREhHb1AzJeBDSV3kiLWUJAzXzLS2gIQAt9tMsf9MuJv5QImcV
 Uc0K+Mcc6gJAXHIvvpmZ++nDnFsA8O+3hUElacx90/lSueKgk6UW6WR
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 528cd2932098..2f0e4d9b6dd7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7200,6 +7200,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0


