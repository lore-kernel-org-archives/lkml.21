Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868923;
	b=jw3U1Yyzc9O89R4kf/V3bs+r9H6NiYq7nWVQ3/V1n7LjAxXb5Vk8USTUwvP1InmdHu33
	 kegoLlTcIlig9kY1pi7yt2N+X1G9WdOfH1QRqXPTD0z2Izm8YUPpY1PRbLV8YMei/TKKQ
	 jO7vHcZfwebqoAcmKe5sEFEWL4p0DW0QNtYXD24twcz7Y/Xul0L/ZGA07L99Nn09h2iWU
	 91hp9pa1528ra9MS0JzWB8XAcBd3ozEjKWkmei1CnzE3NC1yUxsZdq7/TNHMZV+5laV5T
	 MRHbevUoDzSglHb3r8dE64TYt/znECrLL7fES0h/qXzkVCxjDeyWgVIrBKwiQZpOBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kn0Qu2d4cKN0L28LQTZFrRjvCPZwr0ZAfUPDouHbN+Q=;
	b=LegMCMWEC8dLmhDzXtLzrNpXOG8W8w2u9w81Td0Bn9ojxUug+5qf0YQPt75Y7ENHnWFs
	 YTyt64KjOin+N191fHv2+0bv72OHNpl9QRFaNAfHx+3Z2fXtDgtlxtM8SECThfkCj8Kzb
	 fTfmMDLzdgwINO+pbvj3plx/xLCDYkomq3gDi6zw+XSym35aLS3k8v4by974g7XwbA/yo
	 BBK6tNWwpIUiG4CjkLFLxqknmowTa+9Y1QISmyh1UHczIMKhBCgZZqpqbTOOWmvmmBeks
	 ZFyQo88Nbl49laQsFm2PtPAPvk2RMhxjZVDGnj96vLiLIysrIYV3GAslUvyNAWVBKNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FI/YpsT9";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A48C606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A48C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FI/YpsT9
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so658983666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868922; x=1798473722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kn0Qu2d4cKN0L28LQTZFrRjvCPZwr0ZAfUPDouHbN+Q=;
        b=FI/YpsT9MtWU8F7Qir23YzZk09fJh0jxp5Nvt4ozW3fayPcBdagBgmkj/2DO/DWot7
         d9KLuR2yQJFOCJ/A83r2jm5okah4x4uHbItizXv8+SqRYVCBJSARvRGCgNi9I3fH5Qso
         U8MzbzVg/s3jMaj/UMobrvtG6AfVUV+G0NKdiYkbouyto41JNDVvopPnQ3/Ddb4dLu56
         V19ou7+eWOaqDMoJmlYfzByx0wwJugymKpijpT6baGZwErsTHTGmSUPxzNfHWFMFwUCz
         Eok14rgjDYi1oAxwFAbqryDtVu49cnaP9+KHLF8/6cJWHwAqkPyldk73TZjtLs9LH/DB
         PjrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868922; x=1798473722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kn0Qu2d4cKN0L28LQTZFrRjvCPZwr0ZAfUPDouHbN+Q=;
        b=uOREMfJ5AgszvIRU2MekInRWWaPTPQ7RxL6sm4gV+tPAr2/PFN9U+iNVwSCli7Ifce
         xwGSPDyOHxZwQNYWodeyqoSJb3u5xAC1t4HS8Pt8lAIyxAsZWR+eE10kDBWYZgOkmtgg
         UENe4DYVXcdLf6ciAyHJj3LbRshEoYnfUe6x4FfQRBxcFSNF6flFbPX4ui1sG8WPK79c
         E8g5ZN6BvVs3O07WwSEvI9msPPWYmjc3zy05K4hMwAosVgyBHAPt/QUfGWFBSGCn292G
         e8wqQkQ8QAoFducqSULPSZssVcbgi4grXlCHnB/srto+AYMJY6gWkWVtu/TWSoe0+hWu
         L+Aw==
X-Forwarded-Encrypted: i=1; AL+hErFWoFwmjjoSstMOTi1hsiEUs3Schd//HY3eaqyJs8fvVIApUTds3ZEsN/ySjXQjpfzWyri/0QpmQxJUd1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVzH8bqhVb/BL8dJm6w4lGBGiIaftglK92tSgU+QTX6aNNtW0a
	xVX25ahjsHCxgRztymPleIA0Ac/49rTX0KJp9RkodTNFWQJgE51ZHrc+
X-Gm-Gg: AZFdTZey+Gp/JzaM5r4zfKRX64o5UPkYC7hnNomGlRrtaU9pU33PH7UnWZz/GxwvSKO
	Xo3eQtB3ej7FBwbct4cGS5+orB5UMFOLEgdNpJsDg4VhYgekmR+fYp9leH6FXOBn63xAobv5jlY
	ujFP9ca5vBv1E0WZglOUt28Z264cKOh4rRXtOXDthitxKw7ArgiZkhmT/BT04hhhOWrEwaNUvaR
	HnZcEXFQE2l1959UH02yga3kOvl1QlsRuwDMxwsxlCKkmAwcIhRh5grJgCrhgTO2cIJFfQFM7Ws
	YGy8qONi3Krxn5Tflg4BrZNp/5aRUkl8YjSUvJOpqkmZ5BmZaicVmSTRSGHB1UiSs1E2IAuS7kT
	c10ntUE1qTEMkFo2BeU9DvietjJo0TlwtCHgD8ybCJzgr4F9jZWeQXTkUZn4ZLT4N/wqjlJQBMa
	0dXNSIdO+JXQLokMUWGDKws7rZKto8XtWoYEMHHyG5hweZ8RANQ402/NI/atHTq43axQ60uESWk
	DAT8vH9KPDELZGmoFvQcTq5HFC50hRCZLIX6CsAGZzsuEWgSv/TpYF7bG2JOldAsfgs5/Xz4BYs
	Br7I4nP6MeYmybhYAcodHqi5a/l9Ew92ECo5Rt6SMsABw65N+hPOuJdt8N01Cg13cIX4DCSbzcy
	zxqk=
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id a640c23a62f3a-c599c20066bmr460042366b.2.1797868921273;
        Mon, 21 Dec 2026 08:02:01 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm175479166b.23.2026.12.21.08.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:02:00 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: rabenda.cn@gmail.com
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 17:00:58 +0100
Message-ID: <20261221160058.4581-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221150303.1428296-1-rabenda.cn@gmail.com>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com> <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com> <20261221150303.1428296-1-rabenda.cn@gmail.com>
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

On Mon, 21 Dec 2026 23:03:01 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> It would be best to prepare a minimal test case so that I can re-test it.

Here is one, without IPsec. The board sends UDP packets in which every
word is the number of the packet, and another machine looks for packets
with two different numbers in them. An AI assistant (Claude) wrote it.

On the SF21H8898 (4 cores), 200-byte packets, 6.18.68:

  processes  kernel               bad packets
  4          without the patch    57 of 6.9 million
  2          without the patch     5 of 6.9 million
  1          without the patch     0 of 4.2 million
  4          only th.sync.s added  0 of 7.0 million
  4          with the patch        0 of 9.2 million

It looks like this. The words of the older packet are the stale ones,
and the border between old and new is always at a multiple of 16 bytes:

  bad: words 0-36 of 50 are from packet 536945447, word 37 is from packet 536945480
  bad: words 0-12 of 50 are from packet 25711, word 13 is from packet 25710

So it needs several cores that send at once. On the A210 please keep it
on the C908 cores:

  other machine:  ./cmotest -r
  A210:           taskset -c 0-3 ./cmotest <IPv4 of the other machine> 60 200 4

The K230 has only one such core, so no bad packets there may not mean
much. And if the network card snoops the caches (dma-coherent), the test
can not show anything.

> K230: mimpid 0x50000
> A210: mimpid 0x100d000 (c908v)

Thanks. So all three differ, and the patch could be limited to 0x8a000
if Guo Ren can confirm that the other two do not need it.

Thanks,
Mateusz

--- cmotest.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Does a network card send stale memory, because a cache clean was not
 * finished when the DMA started?
 *
 * Every 32-bit word of a packet holds the number of the packet. A packet with
 * different numbers in it was partly read from memory before the data of the
 * CPU got there, the older number is the stale one. There is no UDP checksum,
 * so that such packets are not lost on the way.
 *
 *   gcc -O2 -o cmotest cmotest.c
 *   other machine:      ./cmotest -r
 *   board under test:   ./cmotest <IPv4 of it> [seconds] [size] [processes]
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define PORT	5555
#define BATCH	64
#define MAXLEN	1472

static uint32_t buf[BATCH][MAXLEN / 4];
static struct iovec iov[BATCH];
static struct mmsghdr msg[BATCH];

static void die(const char *s)
{
	perror(s);
	exit(1);
}

static void receive(int s)
{
	struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(PORT) };
	unsigned long long good = 0, bad = 0;
	int size = 64 << 20;
	time_t last = time(NULL);

	if (setsockopt(s, SOL_SOCKET, SO_RCVBUFFORCE, &size, sizeof(size)))
		setsockopt(s, SOL_SOCKET, SO_RCVBUF, &size, sizeof(size));
	if (bind(s, (void *)&a, sizeof(a)))
		die("bind");
	for (;;) {
		int n = recvmmsg(s, msg, BATCH, MSG_WAITFORONE, NULL);

		if (n < 0)
			die("recvmmsg");
		for (int i = 0; i < n; i++) {
			int words = msg[i].msg_len / 4, first = 0;

			for (int w = 1; w < words; w++)
				if (buf[i][w] != buf[i][0]) {
					first = w;
					break;
				}
			if (!first) {
				good++;
				continue;
			}
			if (++bad <= 20)
				printf("bad: words 0-%d of %d are from packet %u, word %d is from packet %u\n",
				       first - 1, words, ntohl(buf[i][0]), first, ntohl(buf[i][first]));
		}
		if (time(NULL) >= last + 5) {
			last = time(NULL);
			printf("%llu packets, %llu bad\n", good + bad, bad);
			fflush(stdout);
		}
	}
}

int main(int argc, char **argv)
{
	int secs = argc > 2 ? atoi(argv[2]) : 60, len = argc > 3 ? atoi(argv[3]) : 200;
	int procs = argc > 4 ? atoi(argv[4]) : sysconf(_SC_NPROCESSORS_ONLN);
	int s, on = 1, id = 0;
	struct sockaddr_in to = { .sin_family = AF_INET, .sin_port = htons(PORT) };
	unsigned long long sent = 0;
	uint32_t seq;
	time_t end;

	if (argc < 2 || len < 8 || len > MAXLEN) {
		fprintf(stderr, "usage: %s -r | <IPv4> [seconds] [size] [processes]\n", argv[0]);
		return 1;
	}
	for (int i = 0; i < BATCH; i++) {
		iov[i].iov_base = buf[i];
		iov[i].iov_len = MAXLEN;
		msg[i].msg_hdr.msg_iov = &iov[i];
		msg[i].msg_hdr.msg_iovlen = 1;
	}
	if (!strcmp(argv[1], "-r")) {
		s = socket(AF_INET, SOCK_DGRAM, 0);
		if (s < 0)
			die("socket");
		receive(s);
	}

	while (id < procs - 1 && fork())
		id++;
	seq = (uint32_t)id << 28;
	s = socket(AF_INET, SOCK_DGRAM, 0);
	if (s < 0)
		die("socket");
	if (inet_pton(AF_INET, argv[1], &to.sin_addr) != 1 ||
	    connect(s, (void *)&to, sizeof(to)))
		die(argv[1]);
	if (setsockopt(s, SOL_SOCKET, SO_NO_CHECK, &on, sizeof(on)))
		die("SO_NO_CHECK");
	for (end = time(NULL) + secs; time(NULL) < end;) {
		int n;

		for (int i = 0; i < BATCH; i++, seq++) {
			iov[i].iov_len = len;
			for (int w = 0; w < len / 4; w++)
				buf[i][w] = htonl(seq);
		}
		n = sendmmsg(s, msg, BATCH, 0);
		if (n > 0)
			sent += n;
	}
	printf("%llu packets sent\n", sent);
	fflush(stdout);
	while (wait(NULL) > 0)
		;
	return 0;
}
