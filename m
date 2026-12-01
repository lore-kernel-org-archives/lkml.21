Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109374;
	b=GJHFWVwi+MkC2GAWlQjVlTcATiJaFdiS6rgnHChl90zgpST2Y7ZUyEXRjDYzChtuU/uI
	 YlHFh11Xn3ienViV7mvaavHfweyPcAhqX31tfFDZnOjVl2+6S2XLO+dyU3Um3DuxRmsT1
	 aN2L94y5Mo82Y5rV41Z6dasOEv8XMg5BUbZCDInOPVi06PzX4dJ9Qcb5Dzu6GTW8ScPRz
	 wyaZOdEYEB2/B2uDQhKc6LVUXrTGz7v00eMubphz6BLNmj6IthgPWBeFZcOwiAGqjqean
	 wUWqiZrf/7BztuvyQFERh5WRnAo/si5UbHHEGKG2W6LvNavcH4ixKx1tPsagDo3Chcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
	b=W3wW9JrDTnflo61Oqs/Fx4N6MqQG1f0DcbplCC+PH+mIifcddwHuMAlg/tAx1nklB9pr
	 3IvslzPBhDP/fU42YeIR2Co+LXzCDJgibzLwcpnzrcRC/U22M2g+dzfp857bwtTixDHa+
	 jaQ1LkktnQ2ivQRBL9AladpXDJRqxyOM1m7q5FfRhOiD/lkyMLaMSgRMdkpFtCY978U7r
	 PfO7my465VljswFx+3sGjtcLhsw3RAfKG9rBtOMjBAo+HOLVeU6J5QTsbYTdgCMFiuMN7
	 DcKdjeKeDMXOAEeWH3p0CiG9VPmcjrHgCreB68lJNsa8n6n5koUT6EU3muOOAGU6zYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94360606A683
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94360606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c408e21e8acso152456966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109372; x=1796714172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=wlnUWmz48yNi6CX9g8kUblkkfPak4hcasgEG3r5ZSfh+/ewu4PsBD0R0wjSs0/VIoa
         8vpomULVoLjjcjlo6b3RdCxHJUvN2GKtfWwclq1VZfzxa0IaNkijbrJR7hRXW2y1+JkJ
         G4KhM14j8vmVYJ13lmWjsj+jamLWighlkOrOzvyNwk5p2u1SN49yKRB1wdne+rf3oBsY
         KctLxrJ5mklynJen5lInOqAvs4RJZLXRFNvL7wtdSDeCqVW3dA0SKF75A7w3V+q4p0Gj
         W9+KvI3Xiu5cNrh9b9zw331fPs4oB4zRkYPAr6sjNhNQK+as9NqvMFmRLHWBj0/WDxjw
         I30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109372; x=1796714172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=cKhlbLBWhC8XsDnWBSytQTwZGlYKU1WoOAmWAzHhs/tgRJoDgMz5uPYhCkn17FVmNE
         9sbuc9/+k9/BfoCCuEDb7xW8dXfrEnMwaa/tZdLwYwxMg7zDHpCd+oQiAwn5ZimZVLJd
         50BXtUED76lstALG8NUayJMAHfVK10Hw0QhGdRVozwNoMYtETMeMGSRMN3XRqY4lHMap
         b1inyWQvFz7+VlNpua3tJvplxUH7F0p56eZaXXP4F2oAPjHsAWc0sW0la5I8L2bkNf9y
         pb7O3h4qYvxz99EBX2cog+zd0MWnK1yrn8mlIHrpwqLPR6eLY+fDN09iS8Nd3t6PMo7R
         A0Iw==
X-Forwarded-Encrypted: i=1; AL+hErF38erBRm9B6o+cKRRfYRY867/ZBrL4DhNsYsL5NF2SEFcFUJOd+x72/Qk59vN9wrOya2gi6f4XZjeJmiw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pGMu3VKkuQm3J43sZnyQgAdxHjUX3QI1O09OjISanQ3L6RVZi
	R6BEwmmsZjNaVgpyS66oTyHrenSSX22LOu/NZkygGJGhFng+99VW1Kqm
X-Gm-Gg: AZFdTZeFV4xVYVu0grj1fhnbNYRcXR9BXdfQCeQK9ebZ+XHb6K4vCT9QJd3EMTXHdBW
	L39VfNJmYjNrPfVgQPq1ICe6nMFJBO4tBYeNvYC6RdPWfDZxyP9gQUU34AWsl7diKgi8i1o0/YF
	r46UpEX3RonnRzowQAcqUjD3b3jvy+dyYkYdhVMnv87OHQKov7mv4laqzJlUnJ7RxWWn++NcZIK
	ZqqUvtvoOF/R8mFYo93zqCGChr9adCO5NBqgp2jwO+2cySnryTOIUYitdpFQBpGfhALIBGFer83
	XQYn4L3PRxbPMuhB8FAIGK/HggpzcfGXfF2u7IlwGM8LcsMnCIRWP2SG3h+lfvE+52IOL2QDpkA
	jcPor4G41apRaUpOQKu87IIEvSE/8VtIQdpm//AVbfq5SRN+vHdzvANPaWFDd6GLE+DYioXUT3z
	RpvW3cetBKt875iZDYw/x6UHGpXgNJRycH/33YacJzmTs5d6U9tzUezUkWT9GTAuRTTjlXjNVzu
	b2AQMtOkNrY320ymRBTz+byZlbj1DSPmZkDQyruB/pAOElPCvNKS1/Owsfmy9MAvRBzBupmM57K
	wQP1LpLxlHKOLf8Wnkewwg2ccbuiOfo/lDlkkvuyTPZTiOXwZaHoSpaYZJL3qGGJ6nKI92mSLQ=
	=
X-Received: by 2002:a17:906:ad93:b0:c41:8e21:4d62 with SMTP id a640c23a62f3a-c513a4391ffmr2495745566b.1.1796109371847;
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1248376466b.86.2026.11.30.23.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:16:02 +0100
Message-ID: <20261201071602.7924-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.
https://lore.kernel.org/all/20261201071206.7311-1-emmaonana18@gmail.com/

Thanks,
Omokefe
