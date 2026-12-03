Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311005;
	b=YVF0oa7h8x9M08gTaAKWwi0Sb8AqsCpfcoQMak7UV0gU1mfDBw9Est2HNn1h5cg+FnbC
	 w0MKMbTBvB/BZHmpYz8CW4I1XqW/DDH3TnQj3lOgkJZI8A3La2TxTMi9V65vYl5PqFgro
	 sddMjEslXUqFIb1AvkcnTmnFniGlJztHm8znj4EDKIxAOHhHuBKGkNBEn08VMZbAth2T9
	 WHhCQwa497FsAoyhywxFdl80dfYU/JGGnJ2d7BwGfyw7Mw7Z/bhGdi7z5oZr/inNEsbRk
	 fSJfz9eV952ZXPocWVXFkXpOvEu5nhB4nAZcoIyl3yMbTwtSpmw7yTmVam3MqU6J33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311005;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=qnDDTRDvP7GyA33zO8h3fraZ2Q0v5Qj6pCSu8FuLfLk=;
	b=y5jFlQpjQbsfJ75/+zBYP2Bnf7dI6fH5/wHS62aV2QVhfX3ya2ZEPBfWzOScasth0Llm
	 mA5FnowHpJ1cUQVUfvPwR23S8q2yzOtF2ZmcpoR1Hgk6XDYbbZLMeO5tLMPeFM6Rexulf
	 azQwkSmtgAN1dWZsVgY5FppBJql2Uu3F6bmhWIOlhrwhUqyYDhdT3iy+nAnW6N/05313s
	 eylhZoIPkgjYZrQPoq/EcrQhLZIEcfDfLe+jM6Fc4k5GbQ7+ce0dARYVC8ZSFwbu29an+
	 wyxOAkcybP5ejPmfTIu37u5ltQoU9WoSO5vHLGA7KOqZK8jqQGBvUIuMyldGxxySGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GA1Jazb2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=809Ki3uD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99E0606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99E0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GA1Jazb2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=809Ki3uD
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796311003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=qnDDTRDvP7GyA33zO8h3fraZ2Q0v5Qj6pCSu8FuLfLk=;
	b=GA1Jazb2Cz5u6vkVW98twocu/j5K2AqP7crRNRkVTwN2OHYYathirTXmiE9KOjemore0QI
	dN2ayG3Ha6aUAnJ7kVR0RFJgXGbBZ6gfidy1wtL+eXb9f5WRAC26Ig3v1dZzbqtVGv22LA
	7R4QQcm95xJQq4rXFlytL4VnYT8gymlLgd2282FYtdTAh5htTNzAvfAXUZfq10sqVL1xhm
	S7bD0LgLXkaHPXctKIqGJcOJkAx+sW9NlqFT1s7uKfXA8PNKkkzlXU0XGcJf2sys6Rxrje
	G/y3zUOhyCukqp7PMYAmUv1WjYJWmEdH+/Mv8DZuPtMtTZnaCEez7aXo3BY1cA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796311003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=qnDDTRDvP7GyA33zO8h3fraZ2Q0v5Qj6pCSu8FuLfLk=;
	b=809Ki3uDzUERy6QPDNoijEOvGSVhlsxjtdBiiyKcuWmFLuys3iVWfUIYYKDCTSy3aWAri1
	gqaOVfHHT8zomSCQ==
Subject: [PATCH 0/2] timekeeping: Drop some dead conditionals around
 auxiliary clock IDs
Date: Thu, 03 Dec 2026 16:12:50 +0100
Message-Id: <20261203-timekeeping-aux-conditionals-v1-0-e691a3889a80@linutronix.de>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrB1IRmi1VyldhPjXDtooSRRBv
 LvB5bd476CEqEj0qg6K2DTpHApsXZH/uTCAtS8mMfKwYixn/WMEFg0Du3VnP4dec6nclFjE+Kb
 tvHvCUFksEV/d7/37c54XlS0kS24AAAA=
X-Change-ID: 20261201-timekeeping-aux-conditionals-220c389ca7e0
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796310997; l=634;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=96tyePOMi7xdhN/ImIdiBJNSTn88E3NhynnVxZCL0dk=;
 b=B3LJe6Bqm4sGmdJvX/mlDxL26GtmS79BY4yNibXWAhFYyW74UWJZ+TSVuJb07Scv8AdXIHfO2
 +8Brcbn1NOCDoa4FkEI/rLVukxWr58i+us2nmgrE5pCa3QO/6MVTVCA
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Some checks around auxiliary clock IDs can never happen.

Drop the dead code.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Thomas Weißschuh (Schneider Electric) (2):
      timekeeping: Drop the clockid_is_aux_clock() check in aux_get_res()
      timekeeping: Drop the aux_tkd checks in aux_clock_set() and aux_clock_adj()

 kernel/time/timekeeping.c | 8 --------
 1 file changed, 8 deletions(-)
---
base-commit: b4c794ff2b232e081d8ad3f0575eba2c49442949
change-id: 20261201-timekeeping-aux-conditionals-220c389ca7e0

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

