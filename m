Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902681;
	b=Uqxq2tUtCeDyyEnia4OUfdFru5u9hpZ9+FK/00fujdX0bhFu0mre1l3XVbOxBXYL36no
	 PtkVPilKw69TC+srCTPq9rShm8y3xTgueCzGUj/ekOCut0xVExAoSSOvKVFILs0q+n6VI
	 4zj+tlC6xMD5v6QRYmjF2sjtEYJlPfbrvT7egGc7/k4aG9pJwaW9ylwjmRDgmMR7WJsTt
	 aysPAcaOylEa0kZ6AXO0BpVzsefQRwyWe1depCzgxjbgkd2cJ5LGHFlcNuCHC5Lb7pUWb
	 ExmQS861S8Xu6Y0hwnMTqGLiSNuao79Wkrf1E5PDm/lGe3Cv/81mPS4Lah9/jn8qBZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
	b=atEufqwReyfZ4x+8lDjZHkGXiPHiChz6EM7vW8nkxvQHjvS8J7BsiqEUGpeF4V0Gesyu
	 9VWMtqvCzlo5miSmKah5ABuRL0yAxjaA7Kkjx8jKRN/d8fFg+6pGCkqeoQOUWuQUBBlpY
	 qaAaVy4LylYVG121b/reUUo5gCASbAy95O6gITmpmck74wBVgHnT6mjyYbhPYnhg2k+QZ
	 Bt50vRSPc+dCVt6Gg1fIRWnT+nmLoLVjwm38GeVqcfoajK6qFBixotSeCqCPLcL5rVelr
	 Ze/NAHVVD317tT+pbJjfiOZDJkdkWT4qp7pampagut2H8xuoFvgtYFZTcZHbrrxr7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E68B606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E68B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso347127eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902680; x=1797507480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=ERDzdExQ7nAfwxqaAB4UpKIBAHLQ0k1U5UHE/lF2qSBw36ZNQHLk6S+2Ql2ji2fFt0
         lnFDrwl1sd6FsbONcsSdFnkHPK1rGs7yucM7qLdIOEq3ZpO0iqyXa38QWfo8Si1VxNXK
         wACF1/6j2c3pNEWAGK4gsZMMVtI048R6PS4e/yQoja0nVChJkGsug6d5wJaiqvhxcVaN
         5icCCQN3D4LOnSQcuSoOd7JnlZDYsXWGZHaRDu4QBJv7/6YdrFWRye2cT5oCbw3ARZKH
         7B14pElK7nOM2P6HIAxvv3JcTuu1yh+Fp1ugj2LaIzJggWX2hW3/vbrZq9jaSabpj6Gp
         lUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902680; x=1797507480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=vUWG6hPUWuppBF57vvmupiq/QeLY0ScSCH0Yu+GZ4arRgYhCv5HUEKTAascEvIZlKc
         ewKaMdTrfzdWUBhb1ei+F26fQqdn2JyrZhhjO+Z8wLbGVfbHQKuMjeJOs2Mp4AQfhb/z
         3vYD6nm+V+gCrAEfD7FMrqfRsiKk2O0zhwbvurp2JEwXYwE7htDQ7VLXYJjPYkkM2igq
         oZQvRgKxnh94gx/livWqLzNagTd71wGDBxYER7eI8MRjtXs3SzrS09PStPg+N3nyaqDw
         Ei9uV46/lqdVByTqJbrBnc5yQRQCPmJvvMUdToHe5KtFdUxZRXPNIfKCRQvoYPecWVkM
         aNuw==
X-Forwarded-Encrypted: i=1; AL+hErHBIJ8O6pM9vmeVXJsyIDQ0k1aX3MlF9oVJzsrOfnsGTTN3Jkq+1qkn8+CGMaCRUFBDJYsSkvPvE3b4SSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwUu39ObzwY2GMuZurbuTxzYq2UKuTlo98rjtTodARTBORAmWa
	aPuajv3Yx/fj2fRBRflhG+vh6JCC3EF1RXdKKvGPl6Nc01hMYlTjrfM=
X-Gm-Gg: AZFdTZeMVoWKG5t71b0dpdAQXrQwkilYz94RsRAzKIzraG9nhVoD74vzuYe/T0whipD
	mS3Yd/GMvXHAT9q0RPtxc4zFS5XrNdcJeJ0FjjeisOz8cmSRLUTUJPZ7Dlv2awB74tEb7r+n0Qg
	vTiMHsWB3s3fIuorEkrTo2BOfmvp3qazCQvBcirLFB/R0wpFf4/1FzhWykbUTzGS81++fTd2dqF
	50PX+VS0M46OxZmBGGHocoH7A3JBUSJ984J8YHilw04bZQTgWWD/DxhjQ5bjiBDL/DtDXCURdPO
	Nr2Rm1+1nABxGnY4bFfgVmHyTav99XYU/7faKeSq8lgjksSDMqEFgk//zlhRHQyLt2ypy8OSSV/
	yXASyEek5n2wy94qME5H8UcZLPA6fMq6mspgNQ/THxgjXTcDwXF7a9Dxek9JMEwVm5CLO3HqMiz
	uobt1GZ8xF9ALjcDn0N7DQHSkC9eTjWFiSq+BfCkXYd6tgNgI0sdYhVFLmzojR+ofShn48B/NM7
	PtmQ030pOG26h93RC/gEPhREIE6X1OL46xbuGWub/wibMALoqSyf5UQnw++P3RHI9geR/kpfFlX
	5JInq1ReV7hVIsdJxKUxP6w=
X-Received: by 2002:a05:7300:ce09:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-389bc225995mr5140701eec.3.1796902680259;
        Thu, 10 Dec 2026 03:38:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:7eb::ca:1f3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm21888328eec.22.2026.12.10.03.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:59 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
Date: Thu, 10 Dec 2026 17:07:26 +0530
Message-ID: <20261210113730.31109-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179684187452.3148.12429880689347798825@kernel.org>
References: <20261207034410.311191-1-muralikrishna2444b@gmail.com> <179684187452.3148.12429880689347798825@kernel.org>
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

On Wed, Dec 09, 2026 at 06:44:34PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On Qualcomm boards with an IPA modem, the new qrtr_endpoint
>   selftest resets the IPA driver's modem QMI state on every run,…

Right. The bug is in ipa_server_bye(), which acts on a BYE from any
node. The fix is on the list [1]: it ignores a BYE that arrives before
the modem's QMI service is known, and any BYE from a node other than the
modem's, so it covers the handshake window too. v6 will say this in the
commit message instead of below the ---. I'd rather not detect IPA in
the test itself.

> - [Low] The comment on bind_unprivileged_port in
>   tools/testing/selftests/net/qrtr/qrtr_sock.c states a rule that is…

Right, the port is compared as a signed int. v6 will limit the comment
to ports up to 0x7fffffff.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com

pw-bot: cr
