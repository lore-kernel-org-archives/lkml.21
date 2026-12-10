Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.97.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908250;
	b=V2uZjfO63DtUMJM538Mk26TVFnv9CGHqF3mXA4R+deeWZAoFcHWWj7f0ZeCvz/ZQHSd/
	 JZZc/KA7zvAccnKeySDxz9AOSH73cAwS33hVtTt5vVFrYfltd1Jo6PrwK8/dhr9F+02HB
	 9cSvrClJHVeOQvqhwNNkmjnauRdWK17/1assJuBkHSiJMbFF1YRJplbI0jRkQEv/TksC2
	 mjzTdIKkQvbbdmCaj1qZ6UMYY//Cd1bztf5UgyIzfRLiagWNXV+nauDo37suaAfo5I+Hf
	 aIlqxi7hnB3EXZmVp1Drc793lt5YWnImLTO3JduGOEhMEpp/RSbP9ePIUht00xp3+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908250;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=mTqyZbewxzzOufuYVkkZvum8NT8MmMuODEqcR1sSH+Q=;
	b=HKf4tgaMQEZ8x6NfYarnHxIm3BOppSZlsnvUD0k6PdSNNWogkY4CD9BkpWg7WddWK/nt
	 B9rPU+X7fgKD9TkHBNDOsHiZvwBz6O1Pg45qNrD2zxjJid27C+JccfMyTlqlvPfSkxvKp
	 uwhbE8+6P/HepcXZpBuXWVEqwiE4y8dpdJLZrT5KRHupz9cPkhOcQ6SpCYruN+zUNWCA5
	 P5W6DxCSl3FtWESjcAJv+g+4PhHMwxHgv70inB7uTnUQdGVSxc7fcRgBZcus9SxSmd+V8
	 iI80swyolt2E3cArZwG8Ca5xlJnvBZ6R2kOAbiCZ3wkGl3LZ/fsfy7cAkCa0rBWYiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=YfmfjQ23;
	arc=none smtp.remote-ip=178.32.97.206
Received: from 19.mo550.mail-out.ovh.net (19.mo550.mail-out.ovh.net [178.32.97.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84281606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84281606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=YfmfjQ23
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.37.89])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3h0LsKz60DZ
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 032F1C016A;
	Thu, 10 Dec 2026 13:10:38 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:38 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006589fee24-2389-4c46-888c-0c4ee9053ab5,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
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
Subject: [PATCH v6 0/3] platform/x86: dasharo-acpi: Add fan control
Date: Thu, 10 Dec 2026 14:10:32 +0100
Message-ID: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
x-ovh-tracer-id: 11875992221210636271
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTF/Ila4Q6vXYd/TQ3p7VPRTtmWsL7geLb1YyGaalJwbuixmS7uYuAA6G8CyOOY5pPdEeQAeNC17rBrC2gFGawKM8RN80ENlMzpqs/9SbglH4xu8TInBWjeAaFgJTKyZubSNfibAv3iTOeo2ye96BzePsKT6R7vJtd0qCKb9qP+fKnAjJP2DA6fWmWXErWaDwSAbKrI2D9/ZM8zY1pPzfrIUdtpjbPYZXQ4KuHglv7ELbbw3+RePkla1UYSihiOjVKd7Ka0sobzD674LJkXfdoR1NRt0JQuPdZ0ENGYfpq5xNpJX7fPd2urLSQNe1K+76ugXQg+D8v8RjiqauBQxFfgLA/CmvCjcg46dBpai7zDYl2JR/o2ySo//Kz3deK8+7bBZIudsNPP17Bv9jZ8K/3k4Lti8jqHz164jkoZAW3ItS3gcz0abRLdTmO9ZHrCnN8EtnJ5CQie48kTGl+1eHYvs//IYh1yGE5scJWT68RjiV7686MqYmoW8LvnR8opmI6G0P+qUYQFLGZn2FycbykOjNANkK/m4nAtTh+wOpEhcV+zCHp9vBvNIGUxnCqdmQAnw73hSgM4FvVcsoA8KcJmqTRkL9r4bZi95nqnxMQ6b8YG5giUUo0K4HbplUxiC0nQTTEkTuqyxyOUNzeIn6+/0dUuH8/V5HDhf22n7padYLw
DKIM-Signature: a=rsa-sha256; bh=mTqyZbewxzzOufuYVkkZvum8NT8MmMuODEqcR1sSH+Q=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908240; v=1;
 b=YfmfjQ23h9mJtJeM5S7zhZmApCc77FUrIej2XqamXMeqtxvuDOAcdRZJYj707CeupYsChLE+
 tPBijebC4lqnfnDfzzciciCqOhJR2lI915d9LQl4Iz1qrxzzA4u6pC17y6Ms6yPl+oU01W8XQR/
 dHobH5IBoas8XvUQCWNqNcG7d4z2D5Nb83/k12MvxLIYqaWivDH49vmmaKvaG62zZgxmuhQ0S1T
 UgWK31eu2t+6gjxJdBCRY6piYPXBNMqE+/gr16O0P5YaUXpSMvfzeCJUpWKB1Ap+y0z3mLhglQV
 d49fGThrTO8pUWNgoBrLUeIzgjxnC5IDJJJF4baxzRpFw==

Add the capability to directly control fan PWM and configure the fan
curves. The initial version of the driver only supported monitoring
the fans.

Tested on a NovaCustom V560TU laptop with a pre-release
Dasharo firmware implementing the relevant methods.

Link to v1: https://lore.kernel.org/platform-driver-x86/20261113074347.2301465-1-filip.golas@3mdeb.com/
Link to v2: https://lore.kernel.org/platform-driver-x86/20261123105821.305527-4-filip.golas@3mdeb.com/
Link to v3: https://lore.kernel.org/all/20261127074518.3244152-4-filip.golas@3mdeb.com/
Link to v4: https://lore.kernel.org/platform-driver-x86/20261127084910.3355833-1-filip.golas@3mdeb.com/
Link to v5: https://lore.kernel.org/all/20261207064819.1981211-1-filip.golas@3mdeb.com/

Filip Gołaś (3):
  platform/x86: dasharo-acpi: Extract dasharo_call() from
    dasharo_read_channel()
  platform/x86: dasharo-acpi: Add fan mode and PWM write support
  platform/x86: dasharo-acpi: Add EC fan curve support

 drivers/platform/x86/dasharo-acpi.c | 427 +++++++++++++++++++++++++---
 1 file changed, 386 insertions(+), 41 deletions(-)

--
2.56.1

