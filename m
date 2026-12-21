Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873685;
	b=o7Z8u78VAP1G/fxO67etHbmjCAgPOSlShGwJZu/S2WaBbQ/DWBx6upRDK6nuXMxUdyuE
	 qDOxy8N7Tm04MIqaIE7otNvaZaD+l1e3H3tNq5YP7UFlijwXrQyQ3ngiOh/7cno1e1yXS
	 p7YWGSYRRdI2KXGes88aRTOSf/uMJjQvMI1Sg4prpUOk1s9JR4f3e1lBCKsJCHy+Pg4s5
	 4SLRyXDEjOWOLNR7CPJbMU+DHvdv6bjuLl8UoCRoYgcABtUHW0z22NP0c8U3N757lU5+G
	 rr6+6jdgo0hhUwnDsRTznPkaWW01D6PZ4dz38m/9tXzeI1iYvSpws7sX+oMZvGCGAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MG4JUuvZ0xY+HP/fWViaOtaqnlP4huTaFq9M4pamklk=;
	b=JnP2ADsd7e9St01bFehn9heX9oTZTkIRmsdiidMrvaoD1e2c6+p0Xwu0cDWSwcWq0aoQ
	 RTVyS4+KiPgyaeFoGOY0vyydxTQhAnJx40j8+aRJDrdbXqg0AKWLTrFzsaaqlVRWgCXiM
	 TPKTJMoyIIdccps67K+TMsdaRUaLhtWrP9gHXCgORxYPEdQQULeVUpQpjUHBisFkoZ4kP
	 mAArBm+UyoEabZ02eh6yIbbAdxi697/XUfhh4YCmmPsir7SJZDjqy1sA+QZMdDKMZdym6
	 ndbz7bG6dyQwr+O8kTaW7rVKw1JDZrwStfArEoR4Z4OH+HEkvq76mCAhPhEk8iTM29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yi6Esg/+";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAEB60A6F6E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAEB60A6F6E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yi6Esg/+
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5675d6bc8so37845ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873684; x=1798478484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MG4JUuvZ0xY+HP/fWViaOtaqnlP4huTaFq9M4pamklk=;
        b=Yi6Esg/+zJy13fKsmB+nubBCqJnUbKt0odgda5AcyQD+8rESKhojLUZBzfqgJAITrb
         43JjLKTKSQDR0+ySLAJCzjnQ2Sy20CIOhkd2L7YiWvV1BbP14446QzHqw7aV94EdvA/Z
         YqWxMEtoikl1dJZlmkcFd5NWKDfjrHNjF/F34FwVCSnKYkreN/GRjV0y1JkZb7dFP5ek
         nyRfpwJ2rvrW1SI8DvoA/74RS5J8PHtgULLCHJl2syN+LmULRBUZKhdQZc+ql1dCtbzn
         8eQ2YXUdWwDrMSbKIEUkeZIUlZ6gVqGwOWFNd6VOb02Tgw9pI2FKr+kOC1FwE1IbKb+Z
         wPBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873684; x=1798478484;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MG4JUuvZ0xY+HP/fWViaOtaqnlP4huTaFq9M4pamklk=;
        b=vTxrD3KU20j/msekep4z2zWqMcUo+eieQOGtR1poXGzs8rF+1qVvN3mSYQK+WpN73U
         oEKDxiXygKJcTTe5ujOsAvtAyHTOYQHuczUXe65OJjoBAp7+hPpvjde9UdmgoeMTaIrS
         aJRPROoEaxuMD8kG/HIvTeAbEER1a8E32gZfYPbWTDJLaz7Gtz3z0QktnM2HJgZnqPzV
         0zNf2CIc+U/kqzpdsPOEohxUE42kalUuq0tCPpYTH27u0P5RqJ7n6j2/0TYp0Og1w7wT
         SvOKK3NSjbNkvz6heTwv7dJ4JuDbytiGESRs64xB8wMeoaoO+rwVu7z0WxFBSdX55uqq
         OfYQ==
X-Forwarded-Encrypted: i=1; AL+hErGq0eU6GZCtjOOdU7c31PCoDzDP1LlUu4dQPhytBOPkx1Dys3zgsy8ozmkFfc3WSEyiizvtEeR4SbR2GL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVWqK3cju+s5sJrzXHdda44bMmfTRJS/eLR7ROj6yn0YLKzvqd
	3JUcsd+gd4tDE/OvzjhCP9EAmw+0TBFmoKxm1+onAkGLzGCWOfEV99ww
X-Gm-Gg: AZFdTZdtI1K7dHKN6RGo1n61rCrkIzS+oFSyXBp/KbRGQkTolo6FY94sJZxmaWF/XAk
	z1+dJonGaD6BN0Z9NAMmaruwRx5edVXLC1SiaPoSE9pyxJ62aJAhnCltLAWXRkVepi0RZRoha9h
	+DW++YUfstMcnPK6A4ZF5BNuAPz2N69cH5iKRVIbAfsj8ezEtfjeu5wxm4aqd2mQFDnuhsyCCzN
	3iZHLB1auYGFmyPwJ4dKV5RvKnMdrcxAWz9GuF/dn77hLek7s/bRMv18i+vBl6wED3uxIxdAPl5
	r6jFVJ4hvouR/tdDJkEZPNZuCwQR8V12IT+h4XWfkb5WDLgNcTxCMAGSxEmXxjAerfziGXhoVmY
	HX/e+8uqoMygM8N86ommT32F7FjI3LgPerxJAA76qZsoFg6pRWeShms8WQfEZNWHUEqflK0o0gg
	EcGgX3QMenWF0PJGpz8POQfoFTxvldQqJ3O4Uapm9TSFbq5WCcJgF2hLgFB/1JTOxvHLiSgrbG3
	OJ9LvxN/5WIlUYoy2YIVbTgXzN88yQZB7tj+dZ1XF5usxjqRSLD16Lw8qPBcF5xz7J405ZnGxrC
	Nao2BajQg0Vmskj9z9Rfg+H9meEs+ibgoWjG+WUXh5qmej9lbMqXL068jzNqSzjv3OT86zscRYc
	RSYNr
X-Received: by 2002:a17:903:41c1:b0:2f7:41d6:7994 with SMTP id d9443c01a7336-2f741d67a87mr25213775ad.6.1797873683627;
        Mon, 21 Dec 2026 09:21:23 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm23867595ad.57.2026.12.21.09.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:21:23 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Tue, 22 Dec 2026 01:21:16 +0800
Message-ID: <20261221172118.2870898-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221160058.4581-1-matjss3346@gmail.com>
References: 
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

On Mon, 21 Dec 2026 17:00:58 +0100 Mateusz Trzesiński <matjss3346@gmail.com> wrote:

> On Mon, 21 Dec 2026 23:03:01 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> > It would be best to prepare a minimal test case so that I can re-test it.
> 
> Here is one, without IPsec. The board sends UDP packets in which every
> word is the number of the packet, and another machine looks for packets
> with two different numbers in them. An AI assistant (Claude) wrote it.
> 
> On the SF21H8898 (4 cores), 200-byte packets, 6.18.68:
> 
>   processes  kernel               bad packets
>   4          without the patch    57 of 6.9 million
>   2          without the patch     5 of 6.9 million
>   1          without the patch     0 of 4.2 million
>   4          only th.sync.s added  0 of 7.0 million
>   4          with the patch        0 of 9.2 million
> 
> It looks like this. The words of the older packet are the stale ones,
> and the border between old and new is always at a multiple of 16 bytes:
> 
>   bad: words 0-36 of 50 are from packet 536945447, word 37 is from packet 536945480
>   bad: words 0-12 of 50 are from packet 25711, word 13 is from packet 25710
> 
> So it needs several cores that send at once. On the A210 please keep it
> on the C908 cores:
> 
>   other machine:  ./cmotest -r
>   A210:           taskset -c 0-3 ./cmotest <IPv4 of the other machine> 60 200 4
> 
> The K230 has only one such core, so no bad packets there may not mean
> much. And if the network card snoops the caches (dma-coherent), the test
> can not show anything.
> 
> > K230: mimpid 0x50000
> > A210: mimpid 0x100d000 (c908v)
> 

Thanks. I ran it on two boards. The kernels had no fix, so they used
the plain Zicbom cache operations. Both SoCs are dma-noncoherent.

A210 (C908 mimpid 0x100d000), 7.4-rc7, Ethernet (GMAC0, 1 Gbps):

  CPUs     processes  size  time      received       bad
  0 to 3   4          200   2 x 300s  179.5 million  0
  0 to 3   1          200   120s       16.9 million  0
  0 to 3   4           64   120s       40.8 million  0
  0 to 3   4          1472  120s        9.6 million  0
  4 to 7   4          200   120s       34.3 million  0  (C920v2)
  0 to 7   8          200   120s       32.7 million  0

At your rate (57 of 6.9 million), the two 300s runs would show about
1500 bad packets.

With v3, the A210 boots and the network works. I got 0 bad of
16.4 million.

K230 (C908 mimpid 0x50000): the board has no Ethernet. I used a USB NCM
gadget (DWC2 with descriptor DMA). I got 0 bad of about 82 million
packets with 200, 64 and 1472 bytes. Linux runs on only one core there.
This result covers only the single-core case.

Guo Ren, can you check this?

Thanks,
Han

> Thanks. So all three differ, and the patch could be limited to 0x8a000
> if Guo Ren can confirm that the other two do not need it.
> 
> Thanks,
> Mateusz
> 
> --- cmotest.c ---
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * Does a network card send stale memory, because a cache clean was not
>  * finished when the DMA started?
>  *
>  * Every 32-bit word of a packet holds the number of the packet. A packet with
>  * different numbers in it was partly read from memory before the data of the
>  * CPU got there, the older number is the stale one. There is no UDP checksum,
>  * so that such packets are not lost on the way.
>  *
>  *   gcc -O2 -o cmotest cmotest.c
>  *   other machine:      ./cmotest -r
>  *   board under test:   ./cmotest <IPv4 of it> [seconds] [size] [processes]
>  */
> #define _GNU_SOURCE
> #include <arpa/inet.h>
> #include <stdio.h>
> #include <stdint.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/socket.h>
> #include <sys/wait.h>
> #include <time.h>
> #include <unistd.h>
> 
> #define PORT	5555
> #define BATCH	64
> #define MAXLEN	1472
> 
> static uint32_t buf[BATCH][MAXLEN / 4];
> static struct iovec iov[BATCH];
> static struct mmsghdr msg[BATCH];
> 
> static void die(const char *s)
> {
> 	perror(s);
> 	exit(1);
> }
> 
> static void receive(int s)
> {
> 	struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(PORT) };
> 	unsigned long long good = 0, bad = 0;
> 	int size = 64 << 20;
> 	time_t last = time(NULL);
> 
> 	if (setsockopt(s, SOL_SOCKET, SO_RCVBUFFORCE, &size, sizeof(size)))
> 		setsockopt(s, SOL_SOCKET, SO_RCVBUF, &size, sizeof(size));
> 	if (bind(s, (void *)&a, sizeof(a)))
> 		die("bind");
> 	for (;;) {
> 		int n = recvmmsg(s, msg, BATCH, MSG_WAITFORONE, NULL);
> 
> 		if (n < 0)
> 			die("recvmmsg");
> 		for (int i = 0; i < n; i++) {
> 			int words = msg[i].msg_len / 4, first = 0;
> 
> 			for (int w = 1; w < words; w++)
> 				if (buf[i][w] != buf[i][0]) {
> 					first = w;
> 					break;
> 				}
> 			if (!first) {
> 				good++;
> 				continue;
> 			}
> 			if (++bad <= 20)
> 				printf("bad: words 0-%d of %d are from packet %u, word %d is from packet %u\n",
> 				       first - 1, words, ntohl(buf[i][0]), first, ntohl(buf[i][first]));
> 		}
> 		if (time(NULL) >= last + 5) {
> 			last = time(NULL);
> 			printf("%llu packets, %llu bad\n", good + bad, bad);
> 			fflush(stdout);
> 		}
> 	}
> }
> 
> int main(int argc, char **argv)
> {
> 	int secs = argc > 2 ? atoi(argv[2]) : 60, len = argc > 3 ? atoi(argv[3]) : 200;
> 	int procs = argc > 4 ? atoi(argv[4]) : sysconf(_SC_NPROCESSORS_ONLN);
> 	int s, on = 1, id = 0;
> 	struct sockaddr_in to = { .sin_family = AF_INET, .sin_port = htons(PORT) };
> 	unsigned long long sent = 0;
> 	uint32_t seq;
> 	time_t end;
> 
> 	if (argc < 2 || len < 8 || len > MAXLEN) {
> 		fprintf(stderr, "usage: %s -r | <IPv4> [seconds] [size] [processes]\n", argv[0]);
> 		return 1;
> 	}
> 	for (int i = 0; i < BATCH; i++) {
> 		iov[i].iov_base = buf[i];
> 		iov[i].iov_len = MAXLEN;
> 		msg[i].msg_hdr.msg_iov = &iov[i];
> 		msg[i].msg_hdr.msg_iovlen = 1;
> 	}
> 	if (!strcmp(argv[1], "-r")) {
> 		s = socket(AF_INET, SOCK_DGRAM, 0);
> 		if (s < 0)
> 			die("socket");
> 		receive(s);
> 	}
> 
> 	while (id < procs - 1 && fork())
> 		id++;
> 	seq = (uint32_t)id << 28;
> 	s = socket(AF_INET, SOCK_DGRAM, 0);
> 	if (s < 0)
> 		die("socket");
> 	if (inet_pton(AF_INET, argv[1], &to.sin_addr) != 1 ||
> 	    connect(s, (void *)&to, sizeof(to)))
> 		die(argv[1]);
> 	if (setsockopt(s, SOL_SOCKET, SO_NO_CHECK, &on, sizeof(on)))
> 		die("SO_NO_CHECK");
> 	for (end = time(NULL) + secs; time(NULL) < end;) {
> 		int n;
> 
> 		for (int i = 0; i < BATCH; i++, seq++) {
> 			iov[i].iov_len = len;
> 			for (int w = 0; w < len / 4; w++)
> 				buf[i][w] = htonl(seq);
> 		}
> 		n = sendmmsg(s, msg, BATCH, 0);
> 		if (n > 0)
> 			sent += n;
> 	}
> 	printf("%llu packets sent\n", sent);
> 	fflush(stdout);
> 	while (wait(NULL) > 0)
> 		;
> 	return 0;
> }
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
