Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542211;
	b=DY8tq/TQAc4RY3RRqLe/ggEf2vA6wgSRENUcKi8f2IRUctSmDOV7SdVRwF8y82GN4aW3
	 YapwSlOB6zw5ZiINHeo+Dy6IMXSy8jBMUJUgHdy8QsL4CpHbSWyPbeaCm2iaMcEDHpbZ/
	 yvIWiUiRD628ArLF6IMHb3qtmRf7zGo6cOXl0aXtfUyC1OKMibzHZ+3g/B2jam3EbkeGy
	 uTsHuP6VKrU/wEDEFqQFrxpjHlGc45SY79UvW/vlKIZbZQewmbd0JYzFXNSNKi92XXc/Y
	 a0Hh83mQqNGqdMu96EXEasMU65YmAAYUz2+F09/cK0SiaTjQGl26KODC2QKQxEDsCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542211;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=NeKYCatfLYDDzQ0c+KkumMqiTspjU+ClzQmL5/X3yJE=;
	b=w6aH7n330r0jFyx8BXeUU4qqX8e7mbkdZvpu9HDQ+WaQvRh5/wPoHIn+iM47N7Hsia8r
	 ULqJa77Mq2m4lDrEuZWhF4O43xK7dYs1N3VhZTSQxhgB4Dbk3RsPimk9GXaL2dntOJdg9
	 xdyCvvv47aCqXwLr20BHNNxPLzTiok+6QO0JdZMZAO/eEd+3JG5URYOjGQ1Qvmi0mW6Jz
	 miyV3S4wJFd3zGgb+vE7XzFAmyI+2yS0OzFHS8FhYkZkJ6Bqi5NG021gFc1ky2lifPRCb
	 Wp5g5t0x7lHrYOn+JAg9ze0uNzPmvjcZ8dH6PhriM8kCRvi0lShr6NbYdo0ZoTf6bDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Flv+RxC4;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0539E606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0539E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=Flv+RxC4
DKIM2-Signature:  i=1; m=1; t=1798542209;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:hU2jiWUvBMPz84WeaKrI1VMhzXGQ
   TTeFsjWWx378tOxwh4WSkCxFSVzdFVWEACEPKv/8LmtENh6jRi9PhVDHzQZwgTe2KE5imBupS7C
   Xo8CPFC/LRoUtU4+sG8Y1+q4RVtqDt9iRvjNLcBkqxNk5yGXTI67qglKQy587cC3GfzzrQQGE9y
   5arjtcf0t1QMsAyW4+pPTJirUQzm9CJkRLF4OqitaFgxnhu/vRqGQuH1DH1berh6AD8M0SqdFsA
   z2SefQ5/CLQkpP1Y/JXAsf/lMmdCMUS/Z7idIo3lwVf2yRDmJS8YrT/IYswdTgHFByprxqgh3oS
   MVmkfQb1qjK7Aw==;
Message-Instance:  m=1;
 h=sha256:
   2HxEt9ZzbDQeB5M9PApHXhrvCKlljtDwxYN0veW0Lss=:
   0JMHCR/Oa+iUW3DTGAH4lRpXMeBeVNeYWODeB1BEDt4=,
  sha512:
   NSLWNHU7hvN4fOJetcISbwIzQQiZXke57em7Q/vAUtRPsN+ST5PRFxOUqezm1UDyNq2Onnr79PkF2HUT8FnyrQ==:
   JTxvMFR9Qi0OFDpn09rdWOmINKPt3wyOCVyf2GfGNtHiCh/J+t3PvC6+eskdGd0FRsmU6em8kAwDSpp1NbN+8g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798542164; x=1799146964; i=jonas@jonasjelonek.de;
	bh=NeKYCatfLYDDzQ0c+KkumMqiTspjU+ClzQmL5/X3yJE=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Flv+RxC4p7UFAgw3XLwcETXku7gRS4pfXxu0ifgHApOvkUF8a4rVZOdWR6SqJwTb
	 crcjV+ErajZiWY70VncmrLeIi3vJZehTcWyoeo+C1UzRyvnHBGPT3lOmpri0TJ4Fn
	 bLJLtOWCkby5RkOKsT31Gi6Iljl5UsIwvp3SzIuSOK8YDFaYhoCho5iSaCl5equYB
	 q5zJJrd5r8LHvguAG1VR4vP7RnJMANwwWYdVaCG4ZVhF0wJaG4nYbdfnqC6BSkVSm
	 F+QiIJ0UNeZ19aUwRBc3HW1niGINnqLbFfGgzyuFn9Xwgc8vxUkOWjq+yR51IEgTn
	 a4NkaJVicJew5rmCKw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MI59b-1xVaoV3CH1-00GoPG; Tue, 29
 Dec 2026 12:02:44 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Adilov <adilov@tutamail.com>,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v4 4/9] i2c: rtl9300: remove unnecessary casts from OF match data
Date: Tue, 29 Dec 2026 11:02:23 +0000
Message-ID: <20261229110228.3051048-5-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229110228.3051048-1-jonas@jonasjelonek.de>
References: <20261229110228.3051048-1-jonas@jonasjelonek.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:YH2eWydVjS59gKxiULX2U1vtbUj58tfjxNmrDo15jvmn78DAwEw
 Skxh3ASsqy8Mj68CE5LvA5h09vF4mViMkcIWrN/sV+LzcSW7MyzqJhot7lQHULkzXsYPABj
 ze4w6xBr26bgYv7ATIo+aM6RreOC0aCW7VEkQNCWZj/DMn3j4UjTgOIMy1fn5gkTmgnINGO
 CbyonhhGLhRbvyMQyamNQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BCZ1o3+QpHE=;Q0QAN4GGaDEcX4FKG2Q1RDzG/W4
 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

The OF match table stores const driver data in a const void pointer.
Casting each address to void * unnecessarily discards const qualification
before the assignment restores it.

Use the implicit pointer conversion instead, preserving const qualificatio=
n
and avoiding redundant casts in future match entries. No behavior changes.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index d7c89024355f..0eabbe434185 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -648,15 +648,15 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c=
_drv_data =3D {
 };
=20
 static const struct of_device_id i2c_rtl9300_dt_ids[] =3D {
-	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D (void *) &rtl9607_i2c=
_drv_data },
+	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D &rtl9607_i2c_drv_data=
 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, i2c_rtl9300_dt_ids);
=2D-=20
2.53.0

