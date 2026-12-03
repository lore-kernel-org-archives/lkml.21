Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290992;
	b=FxLbkGReH8tY0JbCVp5cD3qeucIgzjSB8KxEf929AMKn65HotMo7kw/8VwL1sART47tO
	 OgmIUh/zs/bMIvlwUsjhrmhudO/KbCuiPsqIXtqYz6DVSPBsf0DWQJID2BhbHAeaAD6Y2
	 scd5kwSt9w7Zc0NpriOipH/Sp2fWEK9ayI50cpdq69Qw/bh3ZflMvM0FGAmDaQ4JbQ/nK
	 /GNlmam0RFcDrvallHeGKEwq6gR13sx76ZrnV/+/WqZZmU3J9VPxVlvB6ppPFlE8X+Y+I
	 ZfNEyESPFnnUtazOZcaeJgaHkwrcC9CO0z0TckZsOGYJ+dfcUv+9RtJTgvRaxHaatkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290992;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mgcKfJqlG24enutU38n0Tgi0hY8yEXwuUEA9QQCQvY8=;
	b=w6jN7sW0nsY8zzEYx1ym9/Zz7RUsB5oyEHnFoKwwpWEIiDSxDMz5Ejw/UAWbCxa8BWoU
	 evZ/4xyPoBlm4KK7aHS+N/rlmdn1S7HqCwDQegf2D55AkCiumXgplMSuICOGaowuH/fzR
	 dd19Sfk7fGFOobHVQEGWjTFrh+vVEPI6nvLgpZirUXc5gsbQJaOftYJMypE0XsjYaIEqm
	 /YiQTIfXxL8pzN1gurZko6CrbnHKkvtPpIDLT7tfFxlLmOgvcTf/gjgfjEo48dtMSY/mg
	 IuLLW2hRJ9Tgz1YdBsAVA/NLMHBIeFXNsSctwxvywqYIKAVuETHO+NtRJBhOjU1guIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aE9PV5eK;
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD61606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aE9PV5eK
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mgcKfJqlG24enutU38n0Tgi0hY8yEXwuUEA9QQCQvY8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290989; v=1; x=1796895789;
 b=aE9PV5eKeQasUoSf6B7uH9OJIiG0KQ7BF3O3X5+vzbtmJjf63pZjRgrU8sISY/I5bTr9b9Z7
 5X3N8EphfD63e3D8LNIAaIRsb+TZ3AJBLXbX5NARRqie9OD7ZjcifqVrKCSqFZ+SLAzGP28KNmT
 qaeXXRRGjtqqIi5RUeCrdThM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7aeac6c128fcb1e7;
	Thu, 03 Dec 2026 09:43:09 +0000
X-Mizu-Trace-ID: 7aeac6c128fcb1e7
X-Migadu-Flow: FLOW_OUT
Date: Thu, 03 Dec 2026 10:43:02 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Martin <martin@rfdeck.de>, Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2=5D_wifi=3A_rtw88=3A_restor?=
 =?US-ASCII?Q?e_channel_when_leaving_idle_in_monitor_mode?=
In-Reply-To: <20261203084644.39269-1-martin@rfdeck.de>
References: <20261203084644.39269-1-martin@rfdeck.de>
Message-ID: <138D1072-3D72-4850-9220-79BA3600B039@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 3, 2026 9:46:44 AM GMT+01:00, Martin <martin@rfdeck.de> wrote:
>After a monitor interface is set up a second time on the same channel
>(down, monitor, up, same frequency), the chip no longer works on that
>channel. On 5 GHz the RTL8814AU neither receives nor transmits, and
>the RTL8812AU does not transmit. Setting up the interface on a
>different channel works.
>
>Tested with RTL8814AU and RTL8812AU (USB).
>
>Closes: https://lore.kernel.org/linux-wireless/20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de/
>Suggested-by: Ping-Ke Shih <pkshih@realtek.com>
>Signed-off-by: Martin <martin@rfdeck.de>
>---

With the corrected SOB line,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
