Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221503;
	b=4VlH7w8AiLKl80KFudwveF/9xRXgn1CyCxBfVWlnSJ19cNi0SbXpvE+jzgjjUwk/HWW/
	 /SB3mlI4L4FeOVE06d58AqIZ8ZTvlfHwyB6RXK+B/SiHM6Qx04CbnOLFJ+zmzL1IsjTpq
	 df8dCmGdqIsls3AQ8CLrbpBIDaZElZnwzlZmArR66mV1VvmjzfEbydnix9feQkiQ4mtbH
	 6MwqpmXudTZ8c89LzHm5HxXtDxJvoFSexfgYoarSQFnMNSnjCqm21KcefE+ONUWiDXfFi
	 EMG3Ise1d1Y/MuSvSonh6azC4mEHk6lT3b/GH2LVFGnXMDa5C7RhxtRbUNDD2SE1heQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i8yVoOvyAC2IQ0LQELCaH3tzphzOLm1uF+Zu4PGAqV4=;
	b=sl1XdvStwru/7QHvJkzTXX0QEDQEtzyrdWO7SPCXYkuYhDBJalVqFmM5GKWcbSedRHb4
	 af51NzTqvbsTHntC+RF+kaoQuxCE6jD2BG2VUQvVFNHXZdiWeNmEy7WbbeZcxUC9m1nFz
	 a0bJvQWohkgb8gTjpSDD0wPD3FGZo82qhZ3VGqDsU9QUqOAPtA3L4E8PZ6Fjn8bLOiVF7
	 ucoZF627L41tuZRx0Bs1q8pq+Xy9+PkMaXXO7zfyBWLxAKaAX2lyY1BgPSjsVjYudlSBO
	 d5xwmwME7yAej+TbK9j1OSGz7Yf4xkyptRfGp/YpLMqgtDkTp0ZbjDp3bCmxhP1VEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+Lh2h5D;
	arc=none smtp.remote-ip=74.125.225.134
Received: from mail-wm2-f6.google.com (mail-wm2-f6.google.com [74.125.225.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF11606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF11606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+Lh2h5D
Received: by mail-wm2-f6.google.com with SMTP id 5b1f17b1804b1-4bdbae1bb10so977855e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221501; x=1798826301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8yVoOvyAC2IQ0LQELCaH3tzphzOLm1uF+Zu4PGAqV4=;
        b=a+Lh2h5DcZT8K5QiatuRuSZO6PTg9WHItF7m10bfZHH3agq7m+5knVMEXiuws/0tfK
         q/jpQuTcNDbnvkCCFL42No4+4Yr0MLhVC9zzxYDGyFZ0pokxwSZuhh62Fzf6ubqFUdrH
         6PY46S7rA2yTWMEwJpnZ6CkzOhNNv0BFK1or6heHkRkC5bw1MLPWjKGJUPxdT21yJEvC
         4uyErTafSahlkkF0232DSdn5Op/aYM9f7RIHPmAy2k3qEg3QdO/pwO8F5EYcDxwwedNA
         M9w21iqc0A/GPpC7GStn5DVhekHjbsaT2FrIH4VthXMw/FLll4sxeUNwbe2kyQ1h6S0p
         BVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221501; x=1798826301;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8yVoOvyAC2IQ0LQELCaH3tzphzOLm1uF+Zu4PGAqV4=;
        b=HxybfBfXlRKgtU2CxVZG7k/G8PuP/5AsvtKyvmGK+snkc4Q4hs2o6nOSERXuv1ikhj
         L+iVq2TfOKqXxW5BZyk5Qky4r3dcCFoXogloQQunwbl21wRT/KeKQOpQHdxlSICYHjiE
         jtA7SayaDliYHcJpOaa+s3i7/5kbw4fTqqguoZW+coZkXvVlF2vbgJ6N0BbRoPYm1aEc
         a61EORgAcjc2/Zb4t1zpJCR5mLns7LVWowbZF56n9fJXPe3CxDamQvJn4rbHbUp1+l1B
         ijxej+RisPMKTgW6F7IVWNKqLJXXCT08t8Wnbd/Bux3bLUegaYKY/joHEi8bqriFj0ps
         kuwA==
X-Forwarded-Encrypted: i=1; AL+hErEfK+tnB/wDIy070qrRmoZqng8fCSlvkSdV+Yy0ncbjYjnkXyQkCffeAnwIpwmAZ2eayi2ToZV4oTQ2WVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGchFfnS4JCAn8/m+a+bDmpUBIzPmiIS9pvJRPDs6zN9dOoE9nq
	d1jsvzD/pCCo5DNL8GOF6rWc67r7o7CpxhuWzyoJ+H+GWX142CpRgFie
X-Gm-Gg: AZFdTZeENpWtsKYt20IMMGkTW+aIhnJepI0lQ6fOR2hqz/pncSQz9aw7LyVB5wLfKZd
	Xd+PikuOKmHMSsNPqMBaD606AB4Phdxc6cS4afnbwzC7Mq/nNkTP2afJas7kfa+R5bEjPqbJOZ0
	p6Go0cWKFLWQYoeRhoJWAgEVe5GlyetAlCzbKS0xHTn5Q0AyIbgC7bmLdaI8lDdUrSyKiR8cqUv
	JIX1Ad/H8QiPA7kZSEzKVikAW1dlzfSSfWkjAil13hyk3qY7389/gspCjCeI5E6h8a6nL0FGi3W
	FWgaxsCsMiwnNeHqWecqsHJ+wobF2sbxgMjCbmeGaTfrxr/2jQVmdN8UY8C/kkGP+/g7G2L5Zmk
	6bhG0btF2Gp+K+xFOD7H75dJrWJEiXQdjILOTsq9DFabLkIDKWeODrsrMBV0LiSWkT18ctq9Urz
	X6QaBUusinnoswMkm9gKW3t1BlKhiY3Ka6Y8laoFb6qvPQDb/+sFVhe9v68sIJDUeWvoQJ+51cS
	zZLT8I/n/sbno3/k3LdFma2d6t06j0Q6R1DJNNMP9VB/9hnfjN3RGgK8LQW16fYTkrDARCDg9W7
	BBSmn91GXr6WLxAIl/OpirCMwYpTuQKnT9kT2GJaQAs4i959KjPS382EnVt7wIS84K2/wNnopLs
	deDbWHA==
X-Received: by 2002:a05:600c:a5a4:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdcf8a4196mr122337175e9.2.1798221501240;
        Fri, 25 Dec 2026 09:58:21 -0800 (PST)
Received: from localhost.localdomain ([41.63.177.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm45560433f8f.59.2026.12.25.09.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:58:20 -0800 (PST)
From: "Efraim E. Vander" <efraimvander64@gmail.com>
To: Daniel Pereira <daniel.pereira@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Efraim Vander <efraimvander64@gmail.com>
Subject: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
Date: Fri, 25 Dec 2026 17:57:43 +0000
Message-ID: <20261225175743.50073-1-efraimvander64@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Add the Brazilian Portuguese translation of the CPU load
documentation.

Update the admin-guide index to include the translated
document and remove it from the translation TODO list.

Signed-off-by: Efraim E. Vander <efraimvander64@gmail.com>
---
Changes in v3:
- Move cpu-load to the Core-kernel subsystems section
  to match the English admin-guide index.

Changes in v2:
- Add cpu-load to the admin-guide toctree.
- Remove cpu-load from the translation TODO list.
 .../pt_BR/admin-guide/cpu-load.rst            | 119 ++++++++++++++++++
 .../translations/pt_BR/admin-guide/index.rst  |   6 +-
 2 files changed, 124 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/pt_BR/admin-guide/cpu-load.rst

diff --git a/Documentation/translations/pt_BR/admin-guide/cpu-load.rst b/Documentation/translations/pt_BR/admin-guide/cpu-load.rst
new file mode 100644
index 000000000..56ef8d658
--- /dev/null
+++ b/Documentation/translations/pt_BR/admin-guide/cpu-load.rst
@@ -0,0 +1,119 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+Carga da CPU
+=============
+
+O Linux exporta diversas informações por meio de ``/proc/stat`` e
+``/proc/uptime``, que ferramentas do espaço do usuário, como ``top(1)``,
+utilizam para calcular o tempo médio que o sistema passou em determinado
+estado, por exemplo::
+
+    $ iostat
+    Linux 2.6.18.3-exp (linmac)     02/20/2007
+
+    avg-cpu:  %user   %nice %system %iowait  %steal   %idle
+              10.01    0.00    2.92    5.44    0.00   81.63
+
+    ...
+
+Nesse caso, o sistema considera que, durante o período de amostragem
+padrão, passou 10,01% do tempo executando tarefas no espaço do usuário,
+2,92% no kernel e permaneceu ocioso durante 81,63% do tempo.
+
+Na maioria dos casos, as informações de ``/proc/stat`` refletem a
+realidade com bastante precisão. No entanto, devido à forma e ao momento
+em que o kernel coleta esses dados, às vezes não se pode confiar neles.
+
+Então, como essas informações são coletadas? Sempre que uma interrupção
+do temporizador é sinalizada, o kernel verifica que tipo de tarefa
+estava em execução naquele momento e incrementa o contador correspondente
+ao tipo/estado dessa tarefa. O problema é que o sistema pode ter alternado
+entre vários estados diversas vezes entre duas interrupções do
+temporizador, mas o contador é incrementado apenas para o último estado.
+
+Exemplo
+-------
+
+Imagine um sistema com uma única tarefa que consome ciclos de CPU
+periodicamente da seguinte maneira::
+
+     Linha do tempo entre duas interrupções do temporizador
+    |--------------------------------------|
+     ^                                    ^
+     |_ algo começa a trabalhar          |
+                                          |_ algo entra em suspensão
+                                         (mas é despertado pouco depois)
+
+Na situação acima, a carga do sistema será de 0% de acordo com
+``/proc/stat`` (pois a interrupção do temporizador sempre ocorrerá
+quando o sistema estiver executando a rotina de ociosidade), mas,
+na realidade, a carga estará mais próxima de 99%.
+
+É possível imaginar muitas outras situações em que esse comportamento
+do kernel levará a informações bastante inconsistentes em ``/proc/stat``::
+
+
+	/* gcc -o hog smallhog.c */
+	#include <time.h>
+	#include <limits.h>
+	#include <signal.h>
+	#include <sys/time.h>
+	#define HIST 10
+
+	static volatile sig_atomic_t stop;
+
+	static void sighandler(int signr)
+	{
+		(void) signr;
+		stop = 1;
+	}
+
+	static unsigned long hog (unsigned long niters)
+	{
+		stop = 0;
+		while (!stop && --niters);
+		return niters;
+	}
+
+	int main (void)
+	{
+		int i;
+		struct itimerval it = {
+			.it_interval = { .tv_sec = 0, .tv_usec = 1 },
+			.it_value    = { .tv_sec = 0, .tv_usec = 1 } };
+		sigset_t set;
+		unsigned long v[HIST];
+		double tmp = 0.0;
+		unsigned long n;
+		signal(SIGALRM, &sighandler);
+		setitimer(ITIMER_REAL, &it, NULL);
+
+		hog (ULONG_MAX);
+		for (i = 0; i < HIST; ++i) v[i] = ULONG_MAX - hog(ULONG_MAX);
+		for (i = 0; i < HIST; ++i) tmp += v[i];
+		tmp /= HIST;
+		n = tmp - (tmp / 3.0);
+
+		sigemptyset(&set);
+		sigaddset(&set, SIGALRM);
+
+		for (;;) {
+			hog(n);
+			sigwait(&set, &i);
+		}
+		return 0;
+	}
+
+
+Referências
+-----------
+
+- https://lore.kernel.org/r/loom.20070212T063225-663@post.gmane.org
+- Documentation/filesystems/proc.rst (1.8)
+
+
+Agradecimentos
+--------------
+
+Con Kolivas, Pavel Machek
diff --git a/Documentation/translations/pt_BR/admin-guide/index.rst b/Documentation/translations/pt_BR/admin-guide/index.rst
index cb5a64f82..3fd434daa 100644
--- a/Documentation/translations/pt_BR/admin-guide/index.rst
+++ b/Documentation/translations/pt_BR/admin-guide/index.rst
@@ -104,12 +104,16 @@ Estes documentos descrevem interfaces de administração dos subsistemas
 centrais do kernel, que provavelmente são de interesse em quase qualquer
 sistema.
 
+.. toctree::
+   :maxdepth: 1
+
+   cpu-load
+
 Todolist:
 
 *   cgroup-v2
 *   cgroup-v1/index
 *   cpu-isolation
-*   cpu-load
 *   mm/index
 *   module-signing
 *   namespaces/index
-- 
2.43.0

