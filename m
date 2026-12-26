Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326388;
	b=lou0Fkl9SMEG5ocdw2PsX4BiipjAPCikIH1Wyyuvp9IbBJ0e6TfvU/yZhEM/xiGuxAPD
	 8+RWiCK5pFL9DFNQZ3o7koU3UPQMS/bRWWBRVLxf6AIUJENVq/IRflesoOP0p+amHWfxO
	 nLDLG2UFfwcdF3k3RlIwF7FVV0IYf+WDcZcZA+rDgEeO+dUVAiCu4z1kFUQ1YiYrvIZpK
	 Ki7Yv3oRUM1iKqKhKiX+SqgNuUFAxQyxats81z9JsfsSdLViFiZCyLR7V2Sbcb0T2Q6nA
	 nLTUvYK/ofG5aeCE9JaFqkIzQ+UgX/PNtFkRy7B65xXAP8WCXQ7oeMxURJMykliMHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
	b=Ir2Oq2dcuMgdjd745zb+FbJZRW4S1OWRdCTD5ycz+gf4Dli7aBWcD6m6UDtrjPIfXh/g
	 KTrs/PlYpH3ojQ2IVsLCxdhvt3zGR/0k98tTjf8qeq6StTmOAbbPhpb5Ognbf8FNFqMdF
	 uft31YWEERZ85asYPmDYZOkTeDKQTkeozFSbo2dpolR2ze/+E5bl8bWlZ7EpunDVumPI6
	 sMCq6HfFiTirEuonGCrnhWPkxt4coWlS0naJKRDLeWnfTm/C5/PjNKGKztAcmdDjm1qFM
	 7Qk03PcepRX+Fys8jaKD+GojinDHV0C/J1p7B9iNU+daKR354APUOcZ9bo+YcqstAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ans8YEh7;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F21B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F21B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ans8YEh7
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619057c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326386; x=1798931186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=ans8YEh7IXOxxx4uoecj4CbB3g0BdvQuxj3VJeSyc1BJHuZ2OUNMXa4BhMwBrwKLhN
         azjFsqHej55PzshTaztQ6mSlI7DJlp0wikO51LTsnc4WZwKjjhLFUWgyysi1kWMekgnZ
         fTTnnwVPkxQG4/rOlEtlUGHulNQczBPZo+vpbw6hSjTOHYvBnqFgL/VZ0Rxu6pcXe6nc
         FJzjTtQwjdH3C+8LsUBDp3i2HoYFQuysbsl9rRSucvyCVX3ZnJmtj9iT3E0gNqUX3srI
         rPMolI7DSJDzbD6W5S64354eh9gZPsGlhAidcNxvdd3VZjj/Ar5b741pChlRmSA/yEUs
         90KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326386; x=1798931186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=Pe8/w2nOx8oqOiTZbHCto+6Mr1jKX5vatpgahHPuzIs8Z/aqg5LOOP1zsLJnaiwked
         TMMc3aN6+3HHu5d1/UbU7jJnWfMAZrho8148tJg5dbt+sG1mfKeIcRclOdvvIcuQ0QUi
         TykPucJbToIVjKrgmYEejIhcXZBqe/heMhpxUK/zEeCBcVxhMLVI7iIoq3fpoIkUj1R0
         +b7UNW2xlrkctDBXwLkIYO9pyTfq7jEeaIVHMfpM+zayj4cbJ2x3hLeyrYpgMjzbNphr
         tcZHYoAtTffjibZF51wVG42vHT+JxUof4s9lFCdd9AX9FziCZcTMFK/xO34fCA08qiq4
         RrDg==
X-Forwarded-Encrypted: i=1; AL+hErF4RRKkpFo5/6WpRHcfrZPCk7wPaWd3DetaqtR2OoSSUovDi2p1FomyE50iNynugSSlVco5QMrpGAHERR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW69682RplZzUkZLa9ebE9Nkh3yBKFgb9k/idXRQPSlZdC8EVX
	lSNySVhe/dFCTTU+XzPWDoE2iRN2oflV8hSJeoYpxtNI/r4Fq9Z3cnoeSeolgw==
X-Gm-Gg: AZFdTZeA9yT81Pt//SZAHMavwOlGPlCn+zT4OPXlUrUDuZaRXIoDXoNDY6XKYEN6xR6
	a7ABsy7h0/oSZe+PBTh4K1eU29s2Tj87iWC+3O6MQ5IgIavyOabypiHxVguLnw7emN2WdPWbdpe
	HWESE88MDqfhH4Otx2P2UGp2Q2Msr+tEuTxeSpE6duI1jyMjy47qQ/1X9j+xdda9l0FrTSMcQfq
	tp/DSx53utNdTP7zzrFEOmz+PpZsX3DPFoKXJqTyR1prgx8f3n020Ezsriy+vHhIHr8yZQ4vmkN
	/iPVAfrtUtOxcw3DZz8zGFkhC69vt2W1RXHQFPTqR8RWvoc/vXKYjI5h4TiR9mPw86zBYMQEkmi
	8zsANeggz5YaS2YRhEebDIROfCZUqC2Qzbzhv9xaucYaXz6csWWLe2DQiv9/o5ccv5WwIKGVdX4
	rOXrjGvna5Nl8mspxOCbCdRXIFEEgI0fhDtc6L0Cowq6d2sac3m2KI1d8sAKs9mSKtaJwrnIRI+
	wXM/GHV8xx084DrLfjMiFlk8mu4tLatB6Osu7H2Ejm4PwsIs8Za/kVFSP3EaLmk6YBw02go0oQE
	F+d9Q/zpm8dClHWH236lBP0vlVaCWgAxsKyNVEGwEf6Hbin8QZ1WJ/NrgKL+ej3s1X7QzO+Hf9W
	wuSyW5LR2IiA47PbV7UbAY2qYVt7hAlrYMVqZSw==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c9b8375e1bmr13582788c88.7.1798326386152;
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
Date: Sat, 26 Dec 2026 15:06:17 -0800
Message-ID: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
holdoff register overwrites firmware-internal holdoff state, along with
related F01 suspend, DT property parsing, and doze configuration issues
spotted while looking into it.

Patch 1 is the minimal fix intended for stable and for-linus. The
follow-up patches are intended for next: keeping cached ctrl0 unchanged
across suspend so SMBus/HID resume does not write sleep mode during
reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
and leaving unmodified F01 doze defaults untouched instead of reading
and rewriting them.

Naor, if you have time, I would appreciate it if you could give the
full series a spin on your T490 as well.

Thanks.

Dmitry Torokhov (4):
  Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
  Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
  Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
  Input: synaptics-rmi4 - only write configured F01 doze parameters

 drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------------
 1 file changed, 43 insertions(+), 109 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

