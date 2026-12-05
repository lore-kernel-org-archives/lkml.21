Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508006;
	b=FVMYUmzh8JLjQ+u0WrQ04+Km7jxLBxp5eEZfEaaNpdlYCaIvspDCQBqbvwhgCDqxSdq0
	 eUlEjVATddSP1hJLYcP0ow/a8hwiZr4gG7FQuEGcNTX5ieVRbX53dM30L9dYdUipIGv6g
	 pMPuRBMBYUVLFbHks0i3KYJAKPkeDEolZQB2z/rgANy2J/uxfxE/KoG651boHBPj5UXPW
	 9Aji4CxKLDosYxHmPBQZIT8gtqKKAz7F6wZ5Su17xtOvN6J09GIUQ6C9mTtflye2LG3Qf
	 93GqgNVva5hu8fFCj/uu6l1o7bvzW8r3lbKCyLAaEU6/A3HzIHeCPU2Sa93GNEQcZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
	b=FoBAmImjq0l8nP3MAuiuGe4qSc1rOHEeOPFeTd06sushNdKeXgGxQVF5qUawhU7SlhMM
	 KdPEWA+rjiUl5xC0i4fVI8U4I5ZnBpGuzmh5Sr/8VcHrgY4Dlksk0bI6hymhE7QS1Tfg7
	 OgskUl6GDFfeo4YhEBsl03uW9V3ppForirfrJJHWQYrbw3wVMN2qIJYD+bFJ+adSe0ZbS
	 4pjRG7IQ+fiFrmmxARlyqBE75h3QYMECqhnudRfn1bQO03XSBETYNbY/2DvB8/CgLdJK1
	 /J34KX7gh9/iW6dVqlq2jCt+6Kyuv9iPHbKXohQawsgMrVlxdyK0vgBrj2EpGr8dPdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuw4QLyB;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A03E606A33C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A03E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuw4QLyB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso26966235e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508004; x=1797112804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
        b=uuw4QLyBWznshgztagvcxKQbJc4xXf1jIl0HOMmMMp3qwiuWjUo3LpulL6xkbyYl+i
         Ub1Z8JCtFnGhtTEI0FkWp5JdXlqTkZgT50slrBHzBbrzuLgGqGL0IcT0B+3cjdsMjGO8
         ehOtLm2HozxU0FvZVzRe07n63kHs1xazAjfX63rGMbxIMJqSgkf4bisZR3IWZsIZosq3
         0DBQq4pySHgVkVbcIXwQsB4Zm7WrKd/AX01FU3sXVhpTQBFEB+6iuvtnNpAAaEZ+znJH
         NYSpGv6oIXZmRPbFeu93NbDjJTJvPKCE9OXg5GUvuRAXjpSkq2H6IQkxl9C+hdkSdiRE
         b+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508004; x=1797112804;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
        b=AAymZgm+a2Va65si6MndHy8mRVBnpxriAxfdVbEwgPRzpCrR0l5rxhE2S+pIUCouof
         DNUMt6dDGsSCfKkyJm1QsfqtBvKpPiZ8BRJLnR+ANdQKst8lJ1V3r1/vUFsk3O2BM6qs
         ZqCv4QlTGlDmtpSHi4DS0koZHv/JdDYUc+dHKhXO9Nqw0l+u+pNrtp9azKKI8sSPCdZp
         sfloCevoDjgqOrxBeVMYdF+cnu1pLbXR/63BJY1sP3fKc14JSueARfpYrLuMcyUcKD7E
         /gqsVLmmzD4e32Tks++BMpbbmk9dV9Zx1QWjLAMy63Uk5MLLfNrFfuDnsxJLYHTBnGVr
         dE3A==
X-Forwarded-Encrypted: i=1; AL+hErHlSb07XvqCmdH9fhosm9oYGetB/3C97OJTGEwcweU2SM4XRGQ1mbHh64me+YPjE+NNTteL9Wxa3LvjgFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NZSlfa1EkDoZr3ypBLSAKz4xKCOrEMaJEqaKZW0ppL8rpDa50
	VAFuDHf7wEyAK4gT6Zor0vK+VTgaJkdM4Eo5rbWWkUU7faYa8zGc7Y5NyI936Ztc
X-Gm-Gg: AZFdTZcqzkB6YswV81zKZbrDnKF4u+AIfXXdyTsJ7r+c+ZNXYEIt2QeQyMVUG2HhKEh
	HXkTKnBqNqLRM5ARKuiRudzjMttqvTq0WhzOqkfJnHok3r1aFLb9Cy9vttmMPIF9TJKY7RUuGAp
	bMni/10QYCz2G2nKHxN0axZ9zhYJwteaxLZost28l7WkwRPWr9IICYDIWfEbhJSMOBCRMHIoZpO
	VjC0JQVdRph+gcSRDtO2+ffkonypqWWCozj9SzDo3Cr6bAqKCawI05D69/rPXcNXiQwD9Yxq+9L
	ywM6EZKn1pmI0HvwD2YgHI20X58zZSn6s3RaIAwKzQ7wc58yHb4u9pEt7dH7TWtUEitOcBtKkaB
	tC3JyxsFc5NLTsG7GScBS8QvQk62IfkSyHy1DinGXYlAbWlKeHmVX8jGQdMYrBrdjqWh24HJ5j5
	2XI+17eFIexNSixscfrrD8Ygu29jWX8euzLp9/m7KQ4SwFYWkJ6aUchFJ4Hz7l5iZfy2SIjcmxc
	XCz97HIgva7Pm0lk9nX1PPuw3Kz+ja8zhiTgMIPVAwxD9dbghgoJb/xLQ4xMIsYwYUVerZQ2SYX
	YlEOaMdfNsPEtQ6CFWOSQ2ZQSsbHSJcde8U6M5EdtDJ53RVAeZgpRJ1Fnw==
X-Received: by 2002:a05:600c:6b6e:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bbeb8bb055mr93938405e9.15.1796508003992;
        Sat, 05 Dec 2026 14:00:03 -0800 (PST)
Received: from localhost.localdomain ([31.205.32.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17de711sm60560625e9.4.2026.12.05.14.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 14:00:03 -0800 (PST)
From: Yiming Wang <yiming050305@gmail.com>
To: Alex Shi <alexs@kernel.org>
Cc: Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] docs/zh_CN: Add locking/pi-futex Chinese translation
Date: Sat,  5 Dec 2026 21:59:29 +0000
Message-ID: <20261205215929.97891-1-yiming050305@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Translate .../locking/pi-futex.rst into Chinese.

Update the translation through commit 95ca6d73a8a9
("docs: move locking-specific documents to locking/")

Signed-off-by: Yiming Wang <yiming050305@gmail.com>
---
The initial Chinese translation draft was generated with an AI
assistant (Claude) and then reviewed and revised line by line against
the English original by me. Verified with scripts/checkpatch.pl --strict
(only the MAINTAINERS warning about the new file) and htmldocs builds
via tools/docs/sphinx-build-wrapper, both full and restricted to
translations/zh_CN, with no new warnings.

 .../translations/zh_CN/locking/index.rst      |  2 +-
 .../translations/zh_CN/locking/pi-futex.rst   | 99 +++++++++++++++++++
 2 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/locking/pi-futex.rst

diff --git a/Documentation/translations/zh_CN/locking/index.rst b/Documentation/translations/zh_CN/locking/index.rst
index c3b1c9ae8..88953d234 100644
--- a/Documentation/translations/zh_CN/locking/index.rst
+++ b/Documentation/translations/zh_CN/locking/index.rst
@@ -12,6 +12,7 @@
 
     mutex-design
     spinlocks
+    pi-futex
 
 TODOList:
 
@@ -24,7 +25,6 @@ TODOList:
     * seqlock
     * ww-mutex-design
     * preempt-locking
-    * pi-futex
     * futex-requeue-pi
     * hwspinlock
     * percpu-rw-semaphore
diff --git a/Documentation/translations/zh_CN/locking/pi-futex.rst b/Documentation/translations/zh_CN/locking/pi-futex.rst
new file mode 100644
index 000000000..58f8dbb0b
--- /dev/null
+++ b/Documentation/translations/zh_CN/locking/pi-futex.rst
@@ -0,0 +1,99 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/locking/pi-futex.rst
+
+===============
+轻量级 PI-futex
+===============
+
+我们称其为“轻量级”，原因有三：
+
+ - 在用户空间的快速路径中，启用了 PI 的 futex 完全不涉及内核工作（也不
+   涉及任何其他 PI 相关的复杂性）。无需注册，无需额外的内核调用——只有
+   在用户空间执行的纯粹的快速原子操作。
+
+ - 即使在慢速路径中，其系统调用和调度模式也与普通 futex 非常相似。
+
+ - 内核中的 PI 实现围绕互斥锁（mutex）这一抽象进行了精简，并通过严格的
+   规则使实现保持相对简单：一把锁只能有一个所有者（即不支持读写锁），
+   只有所有者才能解锁，不支持递归加锁，等等。
+
+为什么需要优先级继承（priority inheritance）？
+----------------------------------------------
+
+简短的回答：用户空间的 PI 有助于实现/改善用户空间应用程序的确定性。在
+最好的情况下，它可以帮助实现确定性和良好有界的延迟。即使在最坏的
+情况下，PI 也能改善应用程序中与加锁相关的延迟的统计分布。
+
+详细的回答
+----------
+
+首先，在多个任务之间共享锁是一种常见的编程技术，通常无法用无锁算法取代。
+正如我们在内核（其本身就是一个相当复杂的程序）中所看到的，无锁结构是例外
+而非常态——目前在共享数据结构中，无锁代码与有锁代码的比例大约在 1:10 到
+1:100 之间。无锁编程很难，而且无锁算法的复杂性常常会妨碍对这类代码进行
+可靠的审查。也就是说，关键的 RT 应用程序通常会选择用锁结构而不是无锁算法
+来保护关键数据结构。此外，在某些情况下（例如共享硬件或其他资源限制），
+无锁访问在数学上是不可能的。
+
+媒体播放器（例如 Jack）就是一个合理的应用程序设计示例：多个（具有多个
+优先级的）任务共享持有时间很短的锁。例如，一个高优先级的音频播放线程，
+与中优先级的音频数据构建线程以及低优先级的界面显示线程协同工作。再加上
+视频和解码，优先级层次还会更多。
+
+因此，一旦我们承认同步对象（锁）是不可避免的现实，并且承认多任务的
+用户空间应用程序完全有理由期望能够使用锁，我们就必须考虑如何让用户空间
+能够选用一种具有确定性的锁实现。
+
+大多数反对实现优先级继承的技术论点只适用于内核空间的锁。但用户空间的锁
+不同：在用户空间中，我们无法在临界区内关闭中断或使任务不可抢占，因此
+“使用自旋锁”的论点并不适用（用户空间的自旋锁与其他用户空间的加锁结构
+一样存在优先级反转问题）。事实上，目前几乎唯一能让用户空间的锁（例如基于
+futex 的 pthread 互斥锁）获得良好确定性的技术就是优先级继承：
+
+目前（在没有 PI 的情况下），如果一个高优先级任务和一个低优先级任务共享
+一把锁（这对于大多数稍具规模的 RT 应用程序来说是相当常见的场景），即使
+所有临界区都经过精心编写以保证确定性（即所有临界区的持续时间都很短，并且
+只执行有限数量的指令），内核也无法保证高优先级任务的确定性执行：在低
+优先级任务持有共享锁并执行临界区时，任何一个中优先级任务都可能抢占它，
+并可能无限期地推迟它的执行。
+
+实现
+----
+
+如前所述，启用了 PI 的 pthread 互斥锁在用户空间的快速路径中完全不涉及
+内核工作——它们的行为与普通的基于 futex 的锁非常相似：值为 0 表示未加锁，
+值等于 TID 表示已加锁。（这与基于链表的 robust futex 所用的方法相同。）
+用户空间使用原子操作来加锁/解锁这些互斥锁，而无需进入内核。
+
+为了处理慢速路径，我们新增了两个 futex 操作：
+
+  - FUTEX_LOCK_PI
+  - FUTEX_UNLOCK_PI
+
+如果加锁的快速路径失败（即从 0 到 TID 的原子转换失败），则调用
+FUTEX_LOCK_PI。剩下的工作全部由内核完成：如果该 futex 地址上尚未附加
+futex 队列，代码就会查找拥有该 futex 的任务（该任务已将自己的 TID 写入
+futex 值），并将一个“PI 状态”结构附加到该 futex 队列上。pi_state 中包含
+一个 rt-mutex，它是一种支持 PI、基于内核的同步对象。“另一个”任务被设为
+该 rt-mutex 的所有者，并且 futex 值中的 FUTEX_WAITERS 位被原子地置位。
+随后，当前任务尝试对该 rt-mutex 加锁，并阻塞在它上面。一旦返回，它就已
+获得该互斥锁，接着它将 futex 值设为自己的 TID 并返回。用户空间无需再做
+其他工作——它现在拥有这把锁，并且 futex 值为 FUTEX_WAITERS|TID。
+
+如果解锁一侧的快速路径成功（即用户空间成功地将 futex 值从 TID 原子地转换
+为 0），则不会触发任何内核工作。
+
+如果解锁的快速路径失败（因为 FUTEX_WAITERS 位已被置位），则调用
+FUTEX_UNLOCK_PI，由内核代表用户空间解锁该 futex——同时它也会解锁所附加的
+pi_state->rt_mutex，从而唤醒所有可能存在的等待者。
+
+请注意，在这种方法下，与以往的 PI-futex 方法不同，PI-futex 无需事先
+“注册”。（而由于 pthread 互斥锁现有的 ABI 特性，事先注册本来也不太
+可行。）
+
+此外，在该方案下，“健壮性”（robustness）和“PI”是 futex 的两个正交属性，
+四种组合都是可能的：futex、robust-futex、PI-futex、robust+PI-futex。
+
+有关优先级继承的更多细节，请参阅 Documentation/locking/rt-mutex.rst。
-- 
2.54.0 (Apple Git-157)

