Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827808;
	b=t0ZXPHWEW4W060OHoMV4+zMQNUuI7n4oeKRKb0NH1tW9w33CXuYdRT+QyCg1tXd7u1iH
	 MJjI1axZCCAnNjP3qF7bqisWGm0Oo0n6lEpfTNH/eQ+QYJeIax6XGo5oTWlyS2GN+zdKx
	 A9vUKZ5Sc/PraT4LpI8pdGWlFrFcye7A2URKzG1cJOfQllnTjBMAmjVRyJ2EGoTgfqwSh
	 9Sw1ugHULf99lrTzgEDbSY5wcN+eaYLwhIcN/PTwNgohPmMVxFpbCPIWlciLJqnwyH1WJ
	 a2EQQ9jRzXEsstspx7cTm6/kgMKTBxxl6Ov9b5MOFR+gEyii8Jbm19LkD8F+BKExbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
	b=q1/IvhEgPOYtIsNRNXYLlei0qJv09W6Cp/rsVfOyTmBYh4/rGRhe5x4QzFhwg0kepJmF
	 92QT940bfkyTeQjaNjnEZ1UVQPrB0NArftYtPDT+cgf0W87MS8Xecx82C3GjcOIHtmDKE
	 pVVmwFDFguOpDJt1TztuqNafl4ZD1p1XFWU2vPOkMrSBXjcdP19umFqU0ih6S/AUTu1eB
	 fIGMPh310vlvyg18qI4jjbSooq9a3yOlw0wtuLutFtC5Wv1LHERFIx38Kt+cylx01170i
	 wCDj4rnMOuSORwvcsKfF5n4kAGPZfL+pczIUtmsgO1fPiLZyl4a1h1hCSh+zxL5SlcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2018606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2018606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso16994234eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827807; x=1799432607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=qXTkMOTNyUudb6pU66AnNGGyGEFhoRsJnvhBCdB5Ebiob/tJ29p/qv6z4GwvoxjVUj
         UWs7AELLyWbt/LQQDd5gzp5kFB0uPNogbG+jFvwPcNMneqhIgJkzBaJrhccuR0tuYPDF
         6L89XX4l5DpsMqyoY2A1A0BC63pZ6uVOFXxT9lOe0uYK10tYu5QIhojtcYaqDYMg0wcj
         tdsGA99I+Hdh4p2FzJcntdJ7i2asg6wkfbEY7Xmx6uQybo3zQPNI+qRrBUyvHmaY2XjW
         D0qIAVqxwJfKuwaAAEdAVhkX4SIxzheR+SZQHAR7LlO2jOL/1kXgj+A7sIuJCFacLIS4
         +L/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827807; x=1799432607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=O3qDHa3jbRpjrPXcpbaXlMlzeKgX5jpvEWSdVKKY1kuMK/3P/AGlO9k6EbKH1X3bX/
         ycKONXFty/Wnlr+FDDbXaw+xz5Xnid36Ct4D9qtO0YK5Wv/m8r6O9gA+H0QNyyngC16P
         3fbNL0gqA/j6ygpaIPuRvA8Ftd47DmWAZBd8yxqygoGwXngVsDLSaJoNMcV38I5n2in8
         U1L9+iczbY9IapvRdP2qTW28q4V6EK+/ypMs2vMgBmz0pQmZI2dtK7XncErwlI9MGRpG
         xhKfinEJPaG/xn4Ui6kGxka4YqOGVc1VnfCgRG1Q3ainqn8xYSs3JVDGL/DTI8shKN88
         ZEDw==
X-Forwarded-Encrypted: i=1; AL+hErFGZ5QVMlzFALG678FJCvhPmkHEQsCjc223zEXz+qrbNNimDnt47+R1xNfYNYvjd51f/XUnhG3U3UqT0SA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiieb+0RG9y60AtI9nHdYMHsY395YZY8PS2T9UR8oDaCjzYyFA
	P/p01jceP9/N0zob8CwM2sZ4/n8dkPR/5611XUBJvV9ExV1uJqr46E1S
X-Gm-Gg: AZFdTZeDC+IF1EZJgxQjm0u76YKYU9RCp/SMQMEVOcFN+DH5rbnDkQ0bSHsnGSb81sF
	LzlNvyJRGnr/LyJ7S7ffDuAiMpf6wPc4CLBgFbPGbCOk1064OzQLffDTYV3K2diqh6zyTQSBOUz
	D9NLIZQ+t9qwhP6lNYFperRw8a6A3dRGKY0brJVyIoYI4xGL5hDRMHHg16RLRb7SkOjT0ev2XOk
	cmP0PpD+9jF2UkM5mq0PmIgOh/7k5tGjilfdQFqbxyawt2CsSqLvpQwKgErm6q7f8zqDSZ+RRkP
	S8w/wBJzE+dhCjzK3vw2TAsmd5xG7C9pc3Pd1pnzvMieHdgqShAwrQkGRXaV2QfnrhWCCfrz4CK
	Wqk8zFhL8eBExoQhEtjsNa7ddH1QMy7oaj3f/uPAWO1u6TujhTlTA9oPtOfvAksaLj86c9NBrHy
	Op7yDg9NPQtiAjxyFv9v1Zb6cHfzprys0ty/Saxx9sRbWykfe7Epr00Tqk6/DptFt74mq0Fk40u
	eS6Vq+btYiJA3yw2J0TUsabPzZD9a3ci9nKU8eg4UOWoEh0i5cX186gV0rkc1p2JxHtm/1mRKWN
	773yJTxYUnqqWxwf3zw7LDxCV9ZxOR9DGuzsUOygqOxX5m8kRFGzl0/sx1p/4Zc1t+MCSVVYxN1
	X6TdIIFf9/kcRUBSNaX2Wycg7drYkj//gqR/fpqAkEePt6qpkmlrHavyq+5GVocASKrumlsKLS6
	chiWY6RVOkHX8MCXf8t2HYSQtvi0bj0g3PT7uz8XzlRYHeaYiMAGVaJl4xcY2NGlvUEB29dxfwE
	E8/AOnXRizgXtnAgbC8UA==
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr48973157eec.27.1798827806686;
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] list: Extend CONFIG_LIST_HARDENED to hlists
Date: Fri,  1 Jan 2027 10:22:42 -0800
Message-ID: <20270101182245.1976-1-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

CONFIG_LIST_HARDENED catches corrupted neighbours in list_add() and
list_del(). But hlist_add_*() and hlist_del() have no checks, although a
deletion from a corrupted hlist is an arbitrary write, too: it writes
n->next to *n->pprev. This series adds the checks for hlist and
hlist_nulls, and two LKDTM tests.

Without patch 1, but with CONFIG_LIST_HARDENED=y, the new tests say:

  lkdtm: hlist_add_head() corruption not detected!
  lkdtm: hlist_del() corruption not detected!

With it:

  hlist_add corruption. next->pprev should be pprev (...), but was 0000000000000000. (next=...).
  hlist_del corruption. *pprev should be ..., but was 0000000000000000. (pprev=...)

Cost: instructions per operation, counted with QEMU on x86_64, median of 16
runs with some thousand operations each:

                               LIST_HARDENED=n     =y    =y with this series
  TCP connect, accept, close             39592  39652                  39868
  TCP ping-pong, 1 byte                  14624  14713                  14714
  UDP socket, bind, close                 6471   6474                   6489
  create and unlink on tmpfs              9458   9455                   9500

For fork() and exit() the difference is below the noise. The text of this
small kernel grows by 16 kB (0.3%), CONFIG_LIST_HARDENED alone costs 39 kB.

False positives would be the biggest problem of such checks, since an entry
is not added or removed then. So the code which changes ->first or ->pprev
by hand was checked, and the patched kernel ran with an Ubuntu user space:

  - network namespaces with veth, bridge, vxlan, wireguard, tc, xfrm states
    and policies, nftables with NAT, and conntrack including a resize of
    its hash table, with TCP and UDP traffic
  - ext4, xfs and btrfs on loop devices, and overlayfs
  - kprobes and ftrace
  - 73 different stressors of stress-ng

There was no report, also not with CONFIG_DEBUG_OBJECTS=y and
CONFIG_LRU_GEN=y, which both use ->pprev directly. With KCSAN I only ran
the network part, and it found no data race.

I also tested CONFIG_DEBUG_LIST=y with CONFIG_BUG_ON_DATA_CORRUPTION=y, a
build with clang, and arm64 including protected KVM. The KUnit tests for
lists pass on x86_64 and arm64.

hlist_bl, which the dentry cache uses, is not part of this series. I have a
similar patch for it and can send it next, if this is the right way.

Use of tools: I worked on this with Claude Code, an AI coding assistant
(model Claude Opus 5.6). I asked it to look for useful hardening work in
the kernel, and to test the result in QEMU. It found this gap, and wrote
the code, the test programs and the first version of the texts. I read all
patches before sending them.

Ievgen Bondarenko (3):
  list: Check hlists with CONFIG_LIST_HARDENED
  list_nulls: Check hlist_nulls with CONFIG_LIST_HARDENED
  lkdtm: Add tests for corrupted hlists

 drivers/misc/lkdtm/bugs.c               |  56 ++++++++++++
 include/linux/list.h                    |  88 +++++++++++++++++++
 include/linux/list_nulls.h              |  63 ++++++++++++++
 include/linux/rculist.h                 |  12 +++
 include/linux/rculist_nulls.h           |   6 ++
 lib/list_debug.c                        | 111 ++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |   2 +
 7 files changed, 338 insertions(+)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

