Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731760;
	b=vUmJe7D82J3IZaYcnriUBer7giT8Haza1Rv1TK4I6mzJEPF8ELvYPOuDGoPe0WerAasq
	 y0jE6WIXD3LqbDFMq/EHw+HjE/WFGcCUyPT2oWdKtG0YNq685QSvG2Fkg51nG5DnxffKo
	 9Gf0ORSD9pB2z7xdfaJf0aeQx7A3ASj3DvOYvEkmVzx5ur+k2SNVmaBTgnzkwizvezPXX
	 HgSlAWHsJtZn8IRXI4/98ngt/qnOl7v2uaUbG0XD1CgykpQkWidN0wTamAlOMymsWgvRr
	 /Tw/dlLivAQ4WlsP2HbJ8myCoKPQ5UKoArZbrDLSm1H3seSfCGhzWcz67sRmy2kIVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
	b=qStaRAjGMHbaBtmDKXqOjj4dPGgc29cn6Wi+/QClt11A/4phNIwP9EkMkmKIVdkcd1kP
	 nV7fzyoV3AwsqJw/9U4iSK4DPp1ictkGQ/0s7A7Xm06y8+AyPk62ww9JJAA49YQq40e2g
	 fKV27bcH69wtX6/r6aLjOuZZgIQVYPeU/Y5bmYxlgsx+GMIOAD4Hli4YSRRgthSbOpsyz
	 7oku3ifLZw2uBTHaBmjexzHIwJdCO5wWWYXOmHyj04zsosJx0xcPgDYoeHuVhnQiXFVUr
	 aHoccK5UZLs7X3b37b+kfhxDsrvi+E+6ZX3+FAsonPOCSkX5Y71tDeolw/xgTZeMUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un9hFmLx;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54581606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54581606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un9hFmLx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so4423426f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731759; x=1797336559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=un9hFmLxkHdWmRLqhRo624FYxpSvUMQ6kUN5zHs9GaRZJXal2XKp7K6pOZPu8iLRBg
         wLz8yH2BT5qlnWMv/3ZVl/X+JJ+QfrsxfEKvrUARYPo1xO/8HcIFr9kJFdyR0yJdxJJk
         R0KHeb+JqMjWWkMd+KvbtDM37QPgkiuEfWHvlihPyX0m++xb+bMGbzBP1Ap+JyVPoaGl
         njwQUDU6rX0eYAjzXseDVJyGWrUWiPJRUW6Ui0U7oSrfiWooPwVGyXubB0n+sp41kQ1b
         J+0aHNNfcEKokqg4pDYcpxUsCu+ULhuUOyYqf5Qz1XyjhFbvVjp1MK+bu3Q/MABpiCyj
         AhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731759; x=1797336559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=nz/iv2SPGlbi/bjDQq/uQPbWepDtwsQ0+s7rTcwNv5qur0PWSofJiYrDBOAzUaiZ4C
         hngADa3pbRMS/YdEvAurdrfXcDhuPqQ6TALDI3ZugDJ7NrfPdLmG9mNdrTdVrcRZkHzO
         Ulsn8/Xsn4xaCOIotvzd+zZ/WaXIBsyDVhNszKyB2B6yv6r4k3dRa92kjVus6zbn8WnC
         mkn2TVU0RdlNlbuj0iWDcSTQNeFYDnX+whColWgU+QCNLwUO2TPqbwSd2nTpzko0D/+U
         5rrce/HIqRZzL8c7wRnStuqxJHSOQ3Caj8oj3BimPPxyiLeR4rr6eqBrjERJYjicuahC
         oQ3w==
X-Forwarded-Encrypted: i=1; AL+hErHr94xcNJkeAaitI0PDpCrJKvOhCnhsEm5HB202L51r9YkOCdix4gkQ6FaCFDu0vXvL9yZrzP/QtzijtDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIwX2VVSkF29YIx4n9LGyywPwTPNQXVi1I1dD3VdFkrHK/37pH
	33oZt9lAbqu6ljVwx2IyOww5+ya3gzStqukW8X0z+JS6+X1o5pZgJ860
X-Gm-Gg: AZFdTZeU8YuMAWXdVgwXJsvDlA6cwGJMqhoAuHM4inSYgTKWvbO3AdcRtZxS/QMS+QP
	3VhRQaChA7CEnWYkXm/yZs/+a41acjEXN17WRne9KGOd24mj5OKKRm2Cvx7aI/bw5kv8BbMxjYu
	StvMV+vQaBDSpOYY4jHldXM1CCflMCPIo1DtFiACPV9WHBXuEuI0j4FjuVWPKMc8jFZvXYykg+p
	jt8lWhZkqXpk9AaUB24WZsIWSq1qtbU1gmEjSzvjAaIbW3ExSV3LUGy9CQ+plIIoqtpGNLOGEls
	yJ1I6EUFEVe0uUZ4HhRXupiFNreWq8KUyduuuI+K4pQHaYKLM/wuv0KuItHbR4c6bZNKBBeA5q/
	Jy6O1X7ImiEmHrl+aIRVrxDdPZvDSyRoyS0Q0smJkvt4zX5JJuEJ2tLK/DEzl0+FZxUJeh20Ua1
	aLS49X5zxEQR/a0ZPharzGbtyX3Fr/9+iAqX+5tfLxrzTJciUV4qW23WlkIF+Lnss3K+vddhnEr
	Jiw4O268vi0mmwfs0eH0kUUWQgMDtrTcj0YJBSwv0E+8r8dbqGVJDRQz2j23AAMhILFlAeGQOZh
	9oOxv94LOR2b8pmCusjkLn5DKuxntKbaSUDh8jTsKP6/thV5oR+Gi/s4b5St/lSFqy60Kvz4Iho
	kjSb0dA==
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr26390242f8f.47.1796731758475;
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
Received: from andreayoga.localdomain ([195.96.200.116])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm28325402f8f.14.2026.12.08.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v2] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Tue,  8 Dec 2026 13:09:14 +0100
Message-ID: <20261208120915.178328-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When the page after the tail is the head, simple_rb_move_tail() moves
the HEAD flag past it with a cmpxchg() on tail->link.next.  If
simple_ring_buffer_swap_reader_page() swaps that page out first, the
cmpxchg() fails and the writer moves onto the page anyway, although it
is now the reader page:

  CPU 1 (writer)                    CPU 0 (reader)
  simple_rb_move_tail()             simple_ring_buffer_swap_reader_page()
    new_tail = B  (A->next == B|HEAD)
                                      cmpxchg(A->next, B|HEAD, R)
                                      reader_page = B
    cmpxchg(A->next) fails
    simple_bpage_reset(B)
    tail_page = B

The writer then overwrites the page being read and, after it, unread
pages without counting them in overrun.  These events are lost without
a "[LOST n EVENTS]" notice, and once the buffer is drained a trace_pipe
reader spins in trace_pipe_read() and cannot be killed.

When the cmpxchg() fails, read tail->link.next again: after the swap it
points to the previous reader page, which the reader is done with.

Reproduced and tested with remote_test.  The bug was found with the help
of an LLM, which was also used to write the fix, the changelog and the
tests.

Fixes: 34e5b958bdad ("tracing: Introduce simple_ring_buffer")
Cc: stable@vger.kernel.org # 7.1.x: 2a6d7231c79e: ring-buffer: Skip remote reader page swap when on tail
Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
v2: Shorten the changelog; drop the herd7 test and the reproducer from
    the notes (Vincent).
v1: https://lore.kernel.org/r/20261204164610.37936-1-parri.andrea@gmail.com

 kernel/trace/simple_ring_buffer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/simple_ring_buffer.c b/kernel/trace/simple_ring_buffer.c
index 2dddaef638dc6..f7ec0b9a2df92 100644
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -200,6 +200,9 @@ static struct simple_buffer_page *simple_rb_move_tail(struct simple_rb_per_cpu *
 
 		simple_bpage_set_head_link(new_tail);
 		simple_bpage_set_normal_link(tail);
+	} else {
+		/* new_tail may have been swapped out by the reader */
+		new_tail = simple_bpage_from_link(READ_ONCE(tail->link.next));
 	}
 
 	simple_bpage_reset(new_tail);
-- 
2.53.0

