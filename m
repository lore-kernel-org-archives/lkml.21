Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636585;
	b=Kz7UNj9/HbxTH7BAC1PXrEz1C4xwJ76Q+sDBJ+fE+VXtOh/wJozXrfKuwtyd8kL2UoFi
	 4/D+VNRlg3gRiNNSf2OOFwgK9K2Qv0Vvckmppo6XuALP0PuAHOi+IXHaU1UrTLCcYLnEH
	 T7XQI6KprLiqNwRPSPWFL+J30AfPIrCjK7TfWtoY0APLSMq27VJ8OnQBd4tdRFNx7IQXB
	 FlijnzIibayohkedX5EXQpc4ESgY3iWgCY3oloXnvKscKkHcW/V3TB9/ebT3mF6effQP+
	 cdQZZxKHu2cahjt5iwpR9JFdEOiD4SLTfk5h1j2cFGPu4D1Ii0K9C80YDnPi/0GKMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
	b=n7liWx9cVFCa7Hxa+XO7QausiwpVxloKoUSWfUPuUMitHV61dc17FrSALBzoR/WsOe2O
	 ptUPL73tKefWt4tBLlXqTlpYihH2i4FDTeQqQIoK5FxKDZlxYkEl9IuPt2kc6TKUmkN7K
	 XeFtlFVBfOvRDH21rggaqxT+eBWZjWDxo5YSLZv2WXTbUdMXBupR8EeIXDtpnGWMKjSf+
	 OerScsQHfN6A1ifO0AmRGVBmxgFZOZzp9YidV9dJ0QiFZ7YCIBXEBKN3Wac/BliOOsxIt
	 0nUatiznabtYZYjFHS5Q23Ua4XFU0bT6+BrvWtWo2dXFY3vbKqGO1GWZNFp5BzqXvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Lh4Q8C;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16094606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16094606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Lh4Q8C
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f22973cad1so3587701b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636584; x=1799241384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
        b=b+Lh4Q8CK1tLz+CdY15k/yesBCGsEgsHk+rpWjCdJL390RkL1Qe960yftnWclpHIW8
         WECTt/oHIrwKybkB1dNkQDIgpt9Opng3tmwdk/TfemsQazpI18UzhCLvMjsTHKImzggn
         yJesZERY+g4nRkomNSsODtW19L4GZGAZsJDzk51DXkHILPvxHOMRXMgdUg/cngYM3wqI
         Tw8MLGZtozcQY06OQ6LaWX0djqNTWvbuwkmup3EoLbR6cY90Cy3Ju8b8wOWrTHBtM2gb
         bldX6r4JjZmZvuhKdFSpt9r21/G/Om/vTNqKpZQgCTczOiROk9Q8srWKr5dnHa+FrjSQ
         RsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636584; x=1799241384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
        b=b8XcUID7/1ydxnChMjcEMpZbH35YkeW2Mxm2xw6J987ovuAjPh9tWFtEAg4V2RyIWa
         DbAk/V8AI+qNJSNWXzopn02oHBrq/RRl3y8oL+DV0sRaDCzvoATaARdxHhn8/B9E2pBt
         RkCg0maqzhRLuLbuaAAgBQMGI7YOnyWe56U1vzvg8nJt73LsbmTLmWz4NSJkrCzUO2nL
         DUX+Qd5Ev6S1QjYdectPFqMaHFeGPW11SSUIxFeucN4ufsgDdTmcqwaeWzOlh9xvQ5sI
         MeD3H3SVMiAbFlng5GSQ4DERBVN2XckD3Ei6yHeIOGXkwonG3mAVj5PmWibW7luVsJYF
         BlGQ==
X-Forwarded-Encrypted: i=1; AL+hErF9ahEobwCc8Hu5/MYDCzAbCaCb/mk5pZbsw7RQW9toepOHhOCfyvDd6Fklajs0gmK8PCyJCSn650E7CMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoUcUESOvMK0WBC6vjU16HUa8F7pHf1nG5H6e/QQcKvLJD6pgJ
	ZBesoZg/PNHyXk5v8tucvMFPCq2RHCQvg41gRwplfx6WIFvsdPbd1DSk
X-Gm-Gg: AZFdTZfrroEFql9GOAGlnB6mOFHcOfMK9jviGkHm9z6LDrE3av+0LbwmB1tQWWTF/87
	nMaIdlEx8VgjtON6xVeneukyMW9UbD4mhfgvqkZn9uD307y64BlxPcS7i6iX5ytuzLyt4fIAdC3
	m9SOgJO2MhkAIn7IDIRGr+xHgYUmWF8vUKhNYdTt8AQV2liZGjxcXYTbCNdDwJUmUHlYqW5SWoW
	HA3PF50yu8/0VjAlbnp8nb46JvCfhKORJzE5WDq9qZ46IooOPjsekGsYYpqJFsIrGYB8p7ef/cW
	+xXibMBv7ng+3IHwiMyorp+K06MN/+7XOcSLQpibD1ud5vZUwuBaAR2PnAl3amccc4o27h6rRTd
	QtT+g5XHsu6hcYkUANyIIsGRJ91RuN+dm/NfqSKsVIA40UAA27L0/IAAbOcNEUAgx4pr9gJHjpv
	G2kXc11u16ZWqehx6KOz8an4NjsXTR71lGJ1PzTKQ4iYPPZU/FYc/yntc0ApL1aeS5zKiqOdE4Y
	e8zsXjVSdBpoNXWe0MN0YRNI7Ky9kpcPWzd3wX5SGNggSRFIqZT3b/c7l4fd2VRuhLLmf2q9pzd
	RVjGYMTyH4hHDyZIFnrvlMJAY7A60GyaLxmXmmt6eH6zenTT4/H7m0bn7G67vbw=
X-Received: by 2002:a05:6a00:14c3:b0:8f2:3cdd:b89d with SMTP id d2e1a72fcca58-8f274dfd299mr20836075b3a.55.1798636584195;
        Wed, 30 Dec 2026 05:16:24 -0800 (PST)
Received: from localhost ([47.82.103.134])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm24786323b3a.31.2026.12.30.05.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:16:23 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: sanjay.govind9@gmail.com,
	vi@endrift.com,
	kees@kernel.org,
	lkml@antheas.dev,
	contact@zharov.dev,
	q.tanaka@gmx.com,
	elliotctester@gmail.com,
	ted@mielczarek.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] Input: xpad - ignore short Xbox One packets
Date: Wed, 30 Dec 2026 21:16:11 +0800
Message-ID: <20261230131611.1745083-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ae1761486e8e9d01203591edd5896d1@gmail.com>
References: <20260708135939.774433-1-lgs201920130244@gmail.com> <9ae1761486e8e9d01203591edd5896d1@gmail.com>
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

Hi Dmitry,

On Sat, Dec 26, 2026 at 10:16:31PM -0800, Dmitry Torokhov wrote:
> Every GIP packet has a 4-byte header, so we can check "if (len < 4)"
> once at the top instead of "!len". For GIP_CMD_VIRTUAL_KEY, check
> "if (len < 5)" once before calling xpadone_ack_mode_report(); there is
> no reason to ack a malformed 3- or 4-byte packet.
...
> Instead of adding a "goto no_paddles" inside this long if/else chain,
> could we convert xpadone_process_packet() to a switch on data[0] and
> split the per-command and paddle handling into small helpers? Each
> helper can validate its own length at entry and call input_sync()
> directly, which drops "do_sync" (and fixes the double input_sync() on
> GIP_CMD_VIRTUAL_KEY) and avoids the goto.

Thanks for the review.

I have sent v2 rebased on linux-next with those changes: checking
len < 4 once at the top of xpadone_process_packet(), switching on
data[0], and splitting the per-command and paddle handling into helpers
that validate their required packet length at entry (including len < 5
before xpadone_ack_mode_report()) and call input_sync() directly.

Thanks,
Guangshuo
