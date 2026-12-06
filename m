Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=DpVS75TgIBkNHfTXBVl8gRWqWOhVR1ZFXjBx7JKcfb4koZlGNqflyatEGAD/O/ruY0OW
	 XcLrJoCP1RIb50lc/fYeuZN6ZHQ80YOCnRahENnwnGjLSwjxiwdmpRtgVD/TAm2MNUME2
	 YUDUE4xzQH3sdASAwUFDzyBTTLXFHL8z7izkXTMTmlGcirH+BLkccsbmP5xGXRXWZW5ic
	 8urWCav/SrSiLygoXPO8uSCpvIzW1VyHXTC4lWeGPtU3mT6pjYC3LwElXSvlRMjrCcNza
	 ewATUG+FJBe3dLK6D74l7N4taxwgaa6me+L+Z7P+Zv3U/51+/BytIWbqoqaIOa+wRyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
	b=uazwD/1bvwLih/9hb27MIKH3+C6X0pDnVZR30vu3h5WLgUXZZPCyqRjU61KgqiyR/Mwh
	 NNmVZUYhuSGx3nhPvjgyKBw7cyA4qAkNeDskE6czWd3tzl5cGGQSqO88rjaE1UzEmI6J9
	 6RlVl8uUWiP4+bLbZ20BpMvBzZUx1qADzScpndV8ozn7DFQPQ+VQ9j/0POXr/ypbVnXw+
	 B7Rfwyio9mYqos4lo6yLvQzQD19ObnLvRqw+IIxajnfhP5iPXha6e6FxOokPYuqUiiW+j
	 V+FF2nR1dAwYOc2RQXrhOWltv/RcHyDWK7PmZVNrbVjIZzQb8D49V/CN0n3Z2bBlVlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xHCKK/wE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3624606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3624606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHCKK/wE
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so12050601fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=cP4nqgeNn5O27gkZYwlV9gluNVA1IUjjfre8aMbfGDjTXDQOcFwNKHAEtT1Ui7NXhq
         D/arx6w5e24eg1+8INwsf19FW1biifazb7pdZWpH+rjPJKlG6B/C6SI22ovvp9+t3Nec
         iZ+ibCLZzDvQoeOD/zk+KLgfjSBzts3DsqfiKLa7dO5/LFJTJNVJnaUTuMX45sQPmqWy
         qG43MomQJWWE8NyQawUHJf5p81c3jM3vZnyNBq1I9YRwbi3DcqekWunMKCpioSPK7PSe
         IiA0zeva7YE/ekv+Q0QjRwu7zLIPJLLzAeDkByHEysa68uqxudavBdwhNnKTGItU3MZv
         n0iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        fh=x7EGmOt1+mT6Nob3wnq40lCJ/A/r/URiWcwKytb1fik=;
        b=nQMiTQbHxBnEsP+MQB+tQIyriIOXNB87yj3VNzjq1mC9nkSTqhCOcHHmUsi/0fN28x
         FUaJAAGZBTNhOxektM0H38B/UWR7yTuaSaQbb6uiYsM5/RKpCZC0vkzPeaGtjeNYi4oq
         gZgTyUU71t8KdtcpXQ/CN4kok4/5GzmP91+44fCNPl0b1GJ/R98efANOJz/O++0ygL97
         qVrDiDEoV+qq1Xa5IDcWEzejiyW4UsAQGAE0INCtfGJdODVB8UFbmyBijdzcE6BXBtd2
         cNyUbWqqEhEm4C8KOOPqvF/rXF1lA7Ej0N+J7oXTawtWLw0tl4N/2OQ+2t6rXkrY7kpM
         OD/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=xHCKK/wEWoUCQ305Y/gefgdYrV5FjmsA7a9K4bpdD4bKSudviuHUfu+rXIfnKDW6jv
         JNU4eCdkaPfShAGePaxLWp1265oR1cHeR92uSsu3aa6gpJidk7qCdAPq3RX5uHDQCdvJ
         pntYLbHKSMpuzCPkz9kyycjfrHfkxBw6eP5mKn3Dvyy014JrVmv6iQludqoY0IlV6QWJ
         14wNdsnrG5ocREHjMN9Wt8ItCExu2O/bAMyqmNQmjQWY6KW8fRxlELkjF7Jw2PORuArl
         ee8imznO4Vxx2ALIGOBqQIW6hVdyjBKawzK2s5l72kWllr7aL0iN3anwSPzDGErcW+pw
         SeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=T++EFxQJamayB5IBBiWITlhFrpicWKncOA7M9tHkaUkDb/MaW/aBQUWsFemavct2QZ
         bVn01xQJM8MZQeNFxSBjoLvr/RVY/bVft3QQY48hKmszX7rGgA2SHfSp4x67uW4B39mL
         vCo4uwvyu3YHsLlJh771PrfQEtmAbMGHY2hIBzX4hzboEuMQAB6u41Oj8cxyPoOmt3nM
         G/M7+iusmT40vzfJdSP5dECkPUo2/6iRBnwQkwaAgVm8Lefb9wFgNkT5hF2hJJeywPkp
         aICm8TdHstnsOEchZ25xQUEStZC9XB1iJX5nImzhdRR86Ap/cGbQCCJezX5drNYAB2En
         R9sg==
X-Forwarded-Encrypted: i=1; AL+hErEeGhLXLt7yh1u7wjom9JfinNEWFrNxUCuQUPdSqnwYZVNLAY0q9l0WEQYcPLFvcc/Quf6wUmhLJX0wn5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqgXNwmpgiG6+dceOcuFac76XBCSXe+eyRfihbYWvEZRAiaIJ1
	40gNCvjzOrMxqHieU8+fc0DZeRjhB/qrqSRsmogD4+hP985PV+iUyP+uFvtnS2kYKjEiIU2yVdk
	4Nmb7m4VNVmmzHG3yz0rVOX48C/4XslQ=
X-Gm-Gg: AZFdTZf6wN8EQb6d7sbr2glxH3OTSidAjsVROyvUNlhSuzG/aEsTj8zO0sa5DDJV6CE
	MHym85jexKG3NiEKu6AHCkpHUPN/mTL5CMBvc2XHLseRqwmJ4X/9vbKCE8lNOPpIDLx5lOz9qfw
	OD1kCThX0m4qZsC8REvtrj/lyKWeRikujMWpO3hcknWrfOjRoRqLct+BBIj7W3b/s08yVNFeU4c
	rFOnfTlOb9ZyhzFe+qt3qy8iwu+hDfFabOeVbhVATbr3+d7GAoEb+TdUZqh7Snzuw0VqYoYrK3F
	iUjoAyh7zEiZ6H9CRMGXfAkU7lMaUgyutP88UwZ8n/+PJHd00Ju5v8ug+JNC/k1WVj411K3grNl
	QX7unt35HyjXFgc31dVPU55Iq1XnyJoeXGcC6oRtDb26jtK4DUkTb0b0Wi3/OB7mha9+bndaIPy
	vUjO2FVuvP4UGj7jovtGN4WI2RsQGXz4Cm6NRFUHX50FaoOgrFYqn8PA88RWzEyCvzPxt5USwA1
	5WCWXJEev88ysNaYttRHw==
X-Received: by 2002:a05:651c:a142:b0:3af:ef91:e010 with SMTP id
 38308e7fff4ca-3b004444262mr19066601fa.14.1796555048770; Sun, 06 Dec 2026
 03:04:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 06:04:06 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:43 -0500
In-Reply-To: <179655463739.3307.8964647663655164670@kernel.org>
References: <20261206105211.379-1-luob87709@gmail.com> <179655463739.3307.8964647663655164670@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 06:04:06 -0500
X-Gm-Features: Aa3M54pjCMNW0pFz23kcxaGATOWxYC5rzi5q4ttmmfd2dfqsrD_Kun2097Swk5c
Message-ID: <CALa7h7EQzextfmm9=ja0V6D2g72s0XTfKnovHAu4kdOBaF6Odw@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/2 ("nfc: rawsock: serialize SEND_SHUTDOWN and write queue
  teardown"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: the race window between cancel_work_sync() and
    rawsock_write_queue_purge() was confirmed via ftrace on an
    unmodified kernel; the crash itself was not triggered standalone
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS) with tools/testing/selftests/nci/nci_dev
    (8/8 passed) and 600 virtual_ncidev teardown race iterations.

- Patch 2/2 ("nfc: rawsock: avoid synchronous target deactivation in
  rawsock_destruct()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    using /dev/virtual_nci without delay injection (an AF_NFC
    SOCK_SEQPACKET socket sends one frame and closes concurrently with
    the NCI data response), producing the 30-second ndev->rx_wq stall:

      nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

    Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
    600 virtual_ncidev teardown race iterations (600/600 deactivations,
    0 timeouts), 35 targeted deferred/synchronous deactivation invariant
    tests, and tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
