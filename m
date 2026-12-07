Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.40.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626112;
	b=ieHC38W//JqJrdseVMDXRtNht0c6HSJCnPxlO0IBQTmVaaZFu7bP3enGjwl5nJdc6nfw
	 EP8BB+dy9X6/qC7S9yBD8nYe3t2bSrJWzPSNOY6gvEMMPg7mhQ75GvtiAf03WJ8z3Nhwj
	 83KEQvFqFUbmmSYTkUWGjOGSMD6O3BBhBZXDcgLtTaBAlbVYdQ1NIdevd6rD8gejU8AiJ
	 Ar3rFA/M5R3iwgUjKkydAMqy1oUeAzgbwtLNsCiyW2jRSIG65lO/Bz6L5fHMRsfcpjtih
	 mrJaKLqCw5oe/tq24aSXrabM363/V5or31aITKsCBZVI7Wpy4ShUFnU46fXnE/4wcww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626112;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
	b=DtIGFP6yoHSbkwpQj70P9VMcmYq8dPbG9gFNV1CIYjex/U5MIhhNp1boX4nqoraUoNvb
	 lXmEhWnDJlXjGDdDXhF7Q3QaYA7EA5xCAlpqY6K3ktDEB+rJnGDV2pw2lSX2A3qN+9O9k
	 wogDx9i41F3+1Qdioe9ZKV9OaSZenS3gy7YqPlH1YM+rSbpcqM4ygZOBykutuVKenebzt
	 lUpHChISE5bi55j/aHH8qYgRkLyeeUrNWgcElsaawsAC11CCvajZk7+O3MZcLzrUvdXLy
	 rDbWK1nU/io1BZ0SpfCdrW/ZgaLUN9S1IiurZZjX+jI7kpOQXC9UtDip9s34cPalUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz;
	arc=none smtp.remote-ip=46.105.40.108
Received: from 3.mo583.mail-out.ovh.net (3.mo583.mail-out.ovh.net [46.105.40.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF3B606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF3B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.37.240])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jjXjy4SCjz5wyt
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:48:22 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-rw7nm (unknown [10.108.54.173])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D92478029F;
	Mon,  7 Dec 2026 06:48:21 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
	by ghost-submission-7ccd8bbbb6-rw7nm with ESMTPSA
	id 2B+HIrVWFmtJricAbOUhlQ
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:48:21 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002b4b8fc78-bff7-4e5a-bfa0-a3393994b7b2,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v5 0/3] platform/x86: dasharo-acpi: Add fan control
Date: Mon,  7 Dec 2026 07:48:16 +0100
Message-ID: <20261207064819.1981211-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 6248181534351224815
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGZbn3LurzDwmvStQHUNeIRutYJ268ohEg7ukx2I+W0puAXo+sIulZ9srvbky76I/74htJ7TTfxfKu7ixuOBovPx24yhTf3cxN2RgbJQH9Vn9q+rES4Wvg+KL/OzyX+74Hip75S86oQA1y0AiaG0FjnDpUWcI6njwkUuHjNFkEntAtKIMgnymZ35tCJqLqHP2CmkG2iumRW9SokJ51rQJIR5M+s/oYti1fKKPU67dT3fx5GHIbL4taYRwJEU1fYiqcoAdoKNDLAGj1FTIh88i1Jr13ZDIoa1V+wOhyr2IWF89D1qWCrEiwuxcFJhcQogQkLCPsLV650lbE1CJQzoCmkY2lnpf17YFYsSRtcE4GtBp2Ls+pFRb+C7QFPKabPgy5UfxxOstD8N5kb0QMuq9rz4frya678OZs63iRF3Ih1DLRjVdUHC6gG18tPlGN1rfHpQNSABNpRPShGRebFXmGiODeqJQ8m6naKuns7fPSqXt4b5FNSVDzUtsroblvKFAv9x5Pla0K7FDDEQa+Z9Fk24zwWTDAxjhVKzVUiVM39usRqKWZwydMuzTGE3xyjpTSGIZ00iGYthp3Tomb5hC+d5i5sLimTLVRqZlSoxz+f/89W3zyL5Ypd2UzOdc1iPGDrtSggq+kZXZ1jLDxmmJjuGpfJbesI6X+iLjH3Q4A20A
DKIM-Signature: a=rsa-sha256; bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626102; v=1;
 b=G7vNXBGz7b4Bno7fKR0RYxfhBQ4O7jx6pmIoNLGhL2Cx1oF45FhqiDWIo/CCA/mArkQvvY5A
 xX+wlUMDabDTLwABTT+f5/dhfvAskAvrepeC53hkhNsLCSPNiQE2X5YhvyQN7M7klAOQV0n6wKw
 s8UfS/rb236e11mEJUAtXJsJd+uxHdMKOGaYN5QNuG1iDwtty/yaGfhelyspIcgji7jqkhsw6aP
 RtUsx9NRUFxHoqB+T1K/6J80E7uJi0dA/Pmt93mS5N+rAbqheobPgoUVu7DC1dYouJSsN1m8pvX
 /VS8NPoYhQMlkgLD7BMYAZMCxdUXbdfBO4ijlFXChztLw==

Add the capability to directly control fan PWM and configure the fan
curves. The initial version of the driver only supported monitoring
the fans.

Tested on a NovaCustom V560TU laptop with a pre-release
Dasharo firmware implementing the relevant methods.

Link to v1: https://lore.kernel.org/platform-driver-x86/20261113074347.2301465-1-filip.golas@3mdeb.com/
Link to v2: https://lore.kernel.org/platform-driver-x86/20261123105821.305527-4-filip.golas@3mdeb.com/
Link to v3: https://lore.kernel.org/all/20261127074518.3244152-4-filip.golas@3mdeb.com/
Link to v4: https://lore.kernel.org/platform-driver-x86/20261127084910.3355833-1-filip.golas@3mdeb.com/

Filip Gołaś (3):
  platform/x86: dasharo-acpi: Extract dasharo_call() from
    dasharo_read_channel()
  platform/x86: dasharo-acpi: Add fan mode and PWM write support
  platform/x86: dasharo-acpi: Add EC fan curve support

 drivers/platform/x86/dasharo-acpi.c | 416 +++++++++++++++++++++++++---
 1 file changed, 378 insertions(+), 38 deletions(-)

-- 
2.56.1

