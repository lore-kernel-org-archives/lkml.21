Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193703;
	b=w7Azo+h7YpFQzuVcxGxZPQGVJEihHKLmtrM39F9H+bze92QagyCEdw7SjJkVcToULIeL
	 laPr27UN+X9s8VwVJtw9Rx76qzFL3EHG2dxN2ktxwa55qpMjyYSeLzz7UHEkzFTwuDZt6
	 85RwhJDSWpEoRYKc6QHHm7x0DKkIOPW+QIEW6BHZqOdF3d0fqcZx8kabZBGpDpBAShCG+
	 lpgNxM4W4sx/2lVsbkV/YdORHHTscdgMwbFlwsUTIOPyWm3Yr+KbWLPXr4qZadeCRjg5X
	 K7tSxNs2GnX4m7xBrrieydrG/PRaRh3vDfAhMoCxytij2oYdyLwvy9AIDeI/f7xMK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
	b=PbtfK8Q82aJAzetdkoqJhf4MX+gFVM85TmL8sHfncmxZ6mjA9nb5ovdwKRr0AujeG5Bi
	 jIZu73tHZLVkp8lEmGym/S9fOjbrg1AbM/FZHeePwp4IbXNTKnfAOJO6ImjwYsXt4wPEI
	 UkWLKc1QmbzmAUpLjvJ5n/fDA6HgSPMH5N0r3Gs7X6esrKzgAnEVg/6TDVm6GE8dH9jUv
	 leV5OBwElzIqTgFGZS+tH64KbrI0UB6U99OeqvGjGgkEg4WFQ+huIIO/THNdhsEzDEkVT
	 i6rYSP/0WP2p3w+fOb7wQb18aAh4nVvP8o4bVHpDM7qBoz9m1hH1G9wNsylgoUCrXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCrLuLwD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6790E606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6790E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCrLuLwD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5824306eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798193702; x=1798798502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
        b=vCrLuLwDjVa3AN36XPDmn0cRmN43HSYjx2Zs+yJxNLShPwKiMBpO1r/bzn26QQhAc3
         OZF1vW2yB4r349Kh/8fTnVLSJDMogChZDd7FJD9JlvlpTzdVoZGjOAXxpidiJrirwaR0
         5sLx8GMBK5KEixkSVBhnDb70lK76OeCIPCwDVHvnX4w332ccuxrBd1m1xYorZYdaFcAU
         Fu8VQbfy3QoA17+aQYRrjxjfPSQ6dO5qF754LeHQxq2rx3ZC1JVRWUe/gpbb3GR+gC7V
         HOHEvDVMoPO7vR/BKx5tnLxuoTIxNBAl+rcvPRN4Q3ORf85fQqCJTaiM/YK9efCcz+JE
         ofrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193702; x=1798798502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
        b=tRuXs2PeBCikC/LVM0KW3nHBCn8O6KrhcT57W11Gd7CyxxbdRMx4BZPojFnipZedHb
         rhyDCfvat0ZQR6hLsVSDoN2jS+d+n6sJLKuVmWWNUXfNgfLonaAA6ybS4QH/2Peso8ZR
         LIoP5Fz5MTvusYH2Nwkhdp7/92qAyOaW6Jh2rTk0acu+cafWJc7Dlvxa3jggQP0iz14/
         kQWS/R5e3C1BkMBQlgY6lbLy0F9YDiQtobPfrAP6ck3pHLmuVxAUpJAie19SL+1sBGRB
         w/8JvQyU9+fgyr37LEpVV8TLAEAWt3YmEzWGyrkoV7RDiJfqkoypMYpjDjl7hpX5ce7M
         J+6g==
X-Forwarded-Encrypted: i=1; AL+hErEM+dUi4up7jMeLWKqWlGLsCYfcrhmxnknZBA6IgffwhD6tZsUhteohW5FSpqEGXgz/cQ0RBlhCBkJiOec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmd0+/gpuNlfbmueUSb8RM5GQuWMaHaTNMBkFOj2qkY06PcR8D
	T27klmc/s3UNTxcEhxeJrt0ayiasl/heWzX4j1kaQ6pzbHI8FAIxO2LF
X-Gm-Gg: AZFdTZeiiht4/isdroNWY0XN4xmqih9Qdocn19+4f/+V08hqwNBwiKAfISVMSJpiZTT
	4JuULAelMMo4ozMo1fL1bRyzAWhHeeBtP0AiOniXDj8wGRORzciESsfN+KnWU+LKogknzpISZyW
	vgvNzWiHQPQwzyaJcr2PHan5Ysm4htXG+FLa63FR1cAGV1Rpde+CqOm6lyRDDfY2BH8N31JHnTz
	cB5nTeDdPL8X3jE/odjADEg6WzG9xfi6vFLXmUsDnC+vzxhhnAxnKr7RSTA+jKjOEHmpit5pp5U
	vsd6KFBtpQzaSsPEUyucfkPfSRa/JeCJICLH2W0/n61cqRrCOY+o/EJzX2DBZXkcysJ7DceZbDE
	m5EkYCJC1uiJ25Omv5zPKFIMKwW7mixDV5IfRk65YQDZSJOsRO7afFRCUquIclz+c6lPShQfXWp
	OMSRtWCj4g6kn+OHkCGYvuDfPHXMwQ9VQTxRCe5ORqf4JIToJUQ3RxeXYs5ch7JqxqW62mkFJBo
	BhpcJM/jWFe7FtcMrr/HsiKmpPFVbecU+mrO4ZqrYLeXap+jvKpqznlQhi3pgUWIk7tIurg0NQX
	9gJUjQYbg6RDx/y3AYtjuR+NVrm78ZseFbYnVSFyEsUs9vV0HX6SpAKitcQaVij+4BSyuIPMliF
	3rK5TB6w=
X-Received: by 2002:a05:7022:787:b0:1c9:38be:3d46 with SMTP id a92af1059eb24-1c9b6b6c442mr16058322c88.13.1798193702254;
        Fri, 25 Dec 2026 02:15:02 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm55592250c88.12.2026.12.25.02.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:15:01 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net 2/2] net/sched: sch_htb: reject quantum above INT_MAX
Date: Fri, 25 Dec 2026 10:14:55 +0000
Message-ID: <20261225101455.305685-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220183654.419829-3-jbt24@mails.tsinghua.edu.cn>
References: <20261220183654.419829-3-jbt24@mails.tsinghua.edu.cn>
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

On Sun, Dec 20, 2026 at 06:36:55PM +0800, Baiting Jiang wrote:
> htb_change_class() assigns the userspace __u32 hopt->quantum directly to
> the signed int cl->quantum without an upper bound check, while the
> auto-derived path (!hopt->quantum) clamps its result to [1000, 200000].
>
> Any hopt->quantum > INT_MAX therefore becomes a negative int. When
> deficit drops below zero in htb_dequeue_tree(), adding this negative
> cl->quantum decreases deficit instead of increasing it, keeping deficit
> negative and rotating the class after every packet. This inverts
> borrowed-bandwidth sharing and causes tc class dumps to report negative
> quantum values.

I reproduced this independently, same setup as my review of 1/2
(linux-next 20261211, arm64 QEMU, no KASAN, unprivileged user and net
namespace, dummy device), using your own reproducer with Q=4294967295
against two sibling classes, plus a Q=10000/10000 control.

Unpatched, class 1:2 (quantum set to Q) dumps as "quantum -1" and gets
starved relative to its evenly-configured sibling, which is the
inversion you describe:

                final-burst packets
  1:2 (Q=2^32-1)        15
  1:3 (Q=10000)        111

  control, both Q=10000:
  1:2    65
  1:3    60

With this patch, "tc class add ... quantum 4294967295" fails outright
with "Error: sch_htb: quantum exceeds INT_MAX", class 1:2 is never
created, and the control case (both classes at Q=10000) behaves the
same as on the unpatched kernel, so the fix does not change ordinary
configurations.

I have not tested a value just above INT_MAX (INT_MAX+1) specifically,
only the Q=4294967295 case from your changelog, and I have not re-tested
1/2 of this series together with this patch applied.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
