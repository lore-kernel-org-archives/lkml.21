Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177520;
	b=Fc3z1RR33pHqZVamo8mbPptE7pRvr+sUMGMOBWQsWexCQkwc94cXnup3OEl/bofcplJU
	 43OSwpyf7mo/CAOMUdS2aEgfDqFebigoxcP9PKWl4dMB2K6BNLiGGRq5/m0QMwTCeLeqL
	 bHxXCyTwflZ3HkUvYQP8Hvacux5xmuuqIlx+S7Gaw6Z7BRsxnf0cLmubYF5oaptnaLar0
	 +Gm8axYJB4CKflSzbKXENEawno7PibhgYrbOHeJwAVNlSQWAGml7N7fxciR6PvtZpC9BZ
	 rd/WpD9ajTkMupa/2LzlTNJGSWVzYyRnM1vxe4ivDW/YzsMH4qldou9MSRoNfm4OhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177520;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=H+kOO8aUmxzUSbzI6Cxgq6LIiLVJrRoIVLorZ6j50cFKhauavTCy4y7CkdwJ7BMX2Ibf
	 ubE746ktpb0Lm6Uqv7rxra/5oE2UezTUnfkpQsy1upPnBiqwkalG/mXjz08JktbtN5ydf
	 VKY5mDWTL1NuGPp0mgqvZ+kiZbVBQrBJ9pn+6cuAUujyjP0z/QeY1pyVO78sWsx7mqRQc
	 B67McVZZZfE48ySisvaBu+wi3hMA5Bq1mV8zwE7RPoCLhqKxwOAiJ9SXqe1wCxxKnvhK1
	 po7nsmmbcicnEo6R9TYv1SKREFszyfX4pvfAIZrcoAPKyB7wPWnU0UBmPpkrjNsc2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=i+EMutfI;
	arc=none smtp.remote-ip=66.163.190.146
Received: from sonic315-20.consmr.mail.ne1.yahoo.com (sonic315-20.consmr.mail.ne1.yahoo.com [66.163.190.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4641606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4641606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=i+EMutfI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177518; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=i+EMutfIGNxq8O2bxM6cWRgYsiuJ3Nn5vGtewKzn9XX04G+93MT99IOFyRoYjcjJx2xhOfzOBc1
 ms+Uz35OgbighEdsz+GDSzq0QpF3VaLsxzfg7Ygx0CW1NKTBKabD4WuX2I1chHi3GV0zjFsCbBsjh
 aCNdRiFL4fxLkX4eDoGAo1l6xbhlVNy33orF36NPEuPkOnlrGEA8NuEj71EwcGYByWcCwE/RdD8n3
 HCnWU5L/Q9j77lR2NxNEQJ3BkhRftn08a3MspC27tB/SOuzoOmcD5cGXtEkLHNY2L2WLgSSJxzljM
 QKLleocxIsKxax6um3qGNsMkgO388kfn6e3w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177518; bh=BJiQXvuiLyVyRx2psRrxSTWgfV8e6LaCwRbvDFAKIe+=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=uhibc1uGyOkkSZtilZTXSX0WCu4
 raCad6yhetcOYBCeAa0gdrl0IQPcAJcAsUmeif3Vj88R1ywqnKC9nw9yXFacNQkprhGgGbXe7O6UB
 f9Xu+X0IEGjRZGAdIzl1lhGVZo3nXOaE6+8x1l4/8XXJ0cLCW0EFIHIKQpSvd1q/AAg2IA3lC3HP3
 escfKBTuLn7ae4VJSZTy/zjxK3WeNqO4+c6kDg7eQ+YYHS4aF+Jttawv+hYjdMVTGgpU66m2gdYSc
 zQiEuFjk67X97C3Ts43hEbRXwtJ8DsSQSRHi/vhLbf7+GyNy6hUDcA9Cfe2AR7MnytkbwwzLxE6i9
 F8JIbsw==
X-YMail-OSG: OnAjLGIVM1k9.AH1CsZO7zVggkAu0xSc0I4TvcvTCqUZi_FuoqsymcI75HhvE9S
 cZWYql1HDTB2Ffz.4essWHVuwjtAfGqf3DZafjSjdb83APQ4lCwZKAHJtY0B4UBnDvFAiPab_z7j
 SONB98yIu57HyJjTB3hKQ4NaepqEdZ5hB2.T8iB7SFk2Mxu4QWEG31A.nJszjZ14W16YzWYMxtel
 e2rcD0EQpP3VI6X3t1kxCkkFdJjtT10hHmhfpLKSKCiG4GjFpvsfuNaibp8b1ziqTSG33SrpgOow
 9FFo9tDb_5FEqYX97rIz5sG7niWfYXCWOVv1m6rni_2mArtcyHRQRD.OZZz1VY5s4WAMIbKlkTJa
 tDgpgCY1Ynch.Ic0Dui7oIC9DTXvJnBGBvuBrJwodRe67VgaGnE.rDaQTyWzMQqDuZASXxa7CNH_
 ZSqboRS0NwnVSqr9B2XPaHdTRPzROSdbATzrK0llGtc17cMQTEWYlbxutCwbWNVbDgdDlKWxaI3v
 B.QsYMopfbVwHdCTEFo3ODeYcKfasiyTt4a._9XiiY.kbg69ZnJaU4nfgowvPS1TL_VZWKOZ.EyW
 6ESP.Ulga8tm9otOUS5Y4E1N3KkM3bCs1J.fMDRGwYTAdIhAXQOUHDd9QsVrCHVMfIjTIwUII0uy
 8CfdQVdgB9QMs7zmSyi1qAPI_DTFrIoUtHUmdsGxxGvqDLY8w2EF91XnlmTI4erDJY6pxr7yMlZg
 CKBEPojDmWkWO7_xYk9he95NFUU.8X2F_sYo4UKKEvisHb0YY7WmQbP5Nm_wntw2Rtlso4rR4STy
 Bl5Va0GnsDFXqh49ulJ27i1KYXh5PPEVHLKvUTqn9P.hC3nNqEu3jbK1PW8xSwFmXrRvKoUjR8c9
 HJC5UC0n1ewymOlsWXhR1UXsruZGQ7a9f_wyXCUF153h4JZuMtrKhzux58j656KmJ6O5o_LiNQk_
 jisziO5UwF7m1iSOHB7qwlRhx9JqYjVwDXHB.aLlD6NCGWeaXaafmypHxz1gYmIUNUpHBWnwo88K
 MQ_nh1tixag9pjI81_fuioZFJ7xdMjdmXvCYE9ETUUnvXlOhNy4976N8XROnf_l8u81DWM2.z5KF
 ECGXlGBhXCeStfwn4cXdXpvC6U.fpsfGkPYEqNITFQR04A0U9iirRJ1pFn3eb6jgFoxF94Esn1se
 a0zhXEJJvXyhE4mY3PeWrYof9oL1bI8o627nnYRYV9TVddvfCCEdJn2XefcEoPvvX8QlqPQpAwic
 y_MtbOX8xK_XahfwKPDhtki5uMQhlkgaEEZNfJUs15Fm.659Xjw.gW935WPpVVG842UWIb4L6Kyb
 mo1d7757ysSI15.8PjiFwOAgY_Z5VvX35xQFHmH29X6O4xUxn1pRz.09GkvuA5VP48nTgcSznDnS
 9zWSkJenorZ_3w2WdswCo80xrPGnxD0JZaVWcDGHtDre4FudGOTAAFfXakiPJUviWM.elPZhxG4q
 NjT64Mu5ZGgkCoHQoUvnrcWHYoLWhUI.s67ye8mIp8eThIER9.izg6t3OVLlDMkVvvFjWn3ycCb8
 Q8Fy_2x4Ox5198GfxyG1l9YxJM3Wxx17fw97PQlKRWVfUvYxIrTRqV9PTMDrKCyxgvmeFa.Wxrsg
 mw9XDUrsgZcpQJ8TJsuJ8tvw9I67xvY6rKl2eQi4bYbtWTa_KyUsuljAlvN3cJNA0sBmQXi10lbr
 u4CNR4xTTPORnYtKhNJuIfReYPXC2PC__icPQ87ZiY5wRcKq44QM4uTzMOnaxqEl8h4gW3QgW7sD
 7lE2S5dK1_gQPY1l.Ma5ZSgOw50aDOM7hPXhXtGtQ2.67tmlFd9CttspRqbS5PA_3Bu.X33_09Ot
 9jdEG.zxIlb.G.asMFeZY_lWl4fu9IfhsDank00AaAb5WbTIY7LHYlEnYdPdxeBLI2_yhFTMpQ7s
 T3gngvtlnYOxtRycYHhCN26_xlANMFFv1LaLHyYLWqOX.QhKA0eIFaEXOdD1rtjoKUcDx9zolojx
 7iyonk6Xc0Y.L.jNYHy_02smuw02mqOhjoTqPcUf3we7Q_dmdovGs6l_Ww_ab5RC4F39PBKPuuyr
 _i8mA0r8u8W1g.fp4yaDzAc.fLAKqs94eVD8RLk.EogCHla_XIuAs.kCCUgNuLVu25CVK4iuGLgK
 vv2fLq6G2ASlSO.aUdgwBWzMg0CIQdbmfW2EfyWrBVU26y87aUX0RcZN_MRk3D4xV2K8VrMUoA75
 gZ.ZJQLt.AN96sAu8L_mN8WHGbKM.QPcQuBZxX7l8.ozWnTeyPXx40YC5imsnHiZfi8NLoegODoq
 C4t5afQD_UMoW9Y0hg1SgzhNST5ScmHdchf39Otk-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ce0242e0-47b0-41df-83e3-3a8d7bd78527
Received: from sonic.gate.mail.ne1.yahoo.com by sonic315.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:58:38 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:58:34 +0000 (UTC)
Message-ID: <a9c2325e-9846-4024-9f01-b35f91defa71@yahoo.com>
Date: Sun, 13 Dec 2026 16:58:29 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH net-next v24 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The RTL8367S-VB (chip ID 0x6642) is supported by the rtl8365mb driver
with the changes that follow in this series. It is identified by its
chip ID register, so it does not need a compatible string of its own.
List it under realtek,rtl8365mb.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/realtek.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index 473facd..ca775f6 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -43,7 +43,7 @@ properties:
       realtek,rtl8365mb:
         Use with models RTL8363NB, RTL8363NB-VB, RTL8363SC, RTL8363SC-VB,
         RTL8364NB, RTL8364NB-VB, RTL8365MB, RTL8366SC, RTL8367RB-VB, RTL8367S,
-        RTL8367SB, RTL8370MB, RTL8310SR
+        RTL8367S-VB, RTL8367SB, RTL8370MB, RTL8310SR
       realtek,rtl8366rb:
         Use with models RTL8366RB, RTL8366S
 
--
2.53.0

