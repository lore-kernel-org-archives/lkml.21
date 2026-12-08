Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755388;
	b=K7n9JTVfQ9VRSBpXloY2lUTBRgpmEZog3+GNXNOyPtbYJEPQ0TmMHPuor4G0acV9s5zZ
	 gwFx+cOfEz6e/LjahbfUNXVL6Sss0DbgMso4tA3vO1+dDhVsgTSmAmwn0tqqZxyvJbwsL
	 IGbr5osHKUuE4hWlykdSLQRE4xL7QBQYI/zHhXp/0hfoBfAWtxEfzJR1+YTXTw9QtZOQt
	 WORG5W8jlsgh8hY8gBlcEG3TRZPYNkwUQLWEP686Oc5ycKP7hpmtsDdL+RRoJ1EVqUf8R
	 mCX+oPhLY7o2IoVAz68sWg/2+34vynAapY7mF9C5ZQHO5j5WcJX10DXlDxsWtZmnl0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
	b=XWJeVep++MLiQuiQE3qgJ8Dm6jEJ82/yxMUxOfXhni+xqbHU/KhyraCDgrPfmHJqiEfC
	 0s+yEzG6s4zk7TRSmZ1/TKqCCwU7YAlzWjVV/PCrSeBO9KYN8OZvBI2UXFEWPujddRGVt
	 JvNlFqU4jo2ESahLGUPrRHsEKo43lyT+KGcxOiGTlQu7oVHNf948dqzp30MZDe/IZIihz
	 YsqCGcPrkG9AJmqR7THS3IRgKWx6lg7bZyBuHTaa7QsmsonJM2FZyLonw9lVGoOAfl+Qi
	 TQyHxqyLI1QM6kjS1DczNcjx7sel7N7DBZutrlV5fEm/5cX3S+O1ArvsIks/WCeQ9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56EF606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so165251f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755386; x=1797360186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=zROAvrey+VO8T3x8A4kN3jem31lrulRAZuzMiAHtTjCw1J0SdFQJ9rYGaVPPaNIU6A
         G/XsfjFyYT5WQnLhNp1LVGSVqTL71D0g/mvWWWR1igE55HMV4Vrgt2VSrsrwdfwlw3zh
         dZLUVzSTutF+E21GgZixUmCEQKrlsozNxfc+h7+wvE/Y8ifgfIMK0+L023sf07h7iQ6D
         G4EvlCh/HRJ4Rxlcf2MfpdbPh1k3uUoNCaVj+ekFKFaosaEWdYmrndiCJvIiFdMRO8ir
         ZmOr11HTmScVXIg4IxPZZWpVhZLKxYnKLqHQWCiC+xohcroCsel3GXwUrcQibDLztR5t
         4TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755386; x=1797360186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=z7jMdLB52Bh1aRHd7wSE84l8HvzDx8YviGJzWC9qQW36XHQ4ZYLvMSJAL0mOEIN32A
         2fESwnaLIa4knRGvu81XK2ALzjyRUx206MHrdLqjFub1EP/zIQa7dR4A4FxDRSjmAskf
         5vrMncctwGjcPrdMU8n9+QqY1gic3wrtTx1AU0a2NNz6Xqe01NhS0NozPtsWgQfCtStq
         BoL8Iw8L3tMeE0d2UvwS+stB3nLXwGnS/Foste5YDRZxmpuKHO1PHECP1BRxBokdbBWt
         FaXc4/IBAc5aeNFp02CXEyerM8S6ycHNil894euZ/wp9AyTSfsggsoZeawac54OJ2NIo
         V1cQ==
X-Forwarded-Encrypted: i=1; AL+hErEInq1ufjELOV/0bDK0mwmcGMo+q3x6O8nQvnYXRMPrPyn3kWt+EeAWwL3LKZgqiM+II88cRdrJxEKyLW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbpPCu25DrfIuXNl4wpgrvNtwhQbqyy2HQe2S23W7Ft3CvBiJ4
	f9F4DM6+PDnN+3rNKof9HcVaPLuWXlI+L0yMnjex4TjCY1blKQUQLtqx
X-Gm-Gg: AZFdTZcB2O74DenaX/FMv8au0FqHHXRpPtOym+Pn/jJaYpatug0Tfv5YQSNGk+AjFu+
	LXHpocsr/JUBNpu0tCxOEze+CmGdZAavuh708YXs0filhuRBQjkB/vQsyfBMzPx/2YUU2xYu5W1
	GTNZVLcEdX4IJSr7pWXZnhgDACnpRGimXA5mv57z7wnXY3m4xPdWX6Kp9FgUNrMbJE2yJRJV7F7
	tnuDoCIUy6Uwb9h+gVjYCxsPkEUJTR9j6g59bg8lXvaMLl5ULaqEtN39OUg3aF6XixE+GAFpAkc
	Hj423GWCy44mCSuj/2Nl9yW8ejHHT4sxP0zJe2JzzqPiwvCCfBkuE1DgaxbTviEpksVAyF0iPly
	SDbvQOaAWq8iH/Eozz/VZCjpgFXp1/8bOuiSIxQVHLgPAbvb4mmmUNct/o/tduuElcPcL9NwCWT
	p5mlJaQYPGq4nHjsbc/qvJwf6iLAZ8mnRpbJ3+t3qL5tnwmb2WBlRo++Cpectg67YCDcB8CtBjD
	yjiS26ZD59V47AjrsSe72QjsJ7S7HzjM6AFajxtdRTWbNHJCT7fZNlfXhwri4vFjE8otNE2iATr
	PbH8jYyFtuD/fZVEjv71DXcwICbmV3yogR6DA2/N19ugxEUfgYa4glG6ZxhDsmohBdqJhZudpeK
	71V1nbJ9nFxPNjG3l2I2m88ZjXTC+IZqJo1vem+/jJOA=
X-Received: by 2002:a05:6000:4545:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4e04aa168femr270078f8f.45.1796755385927;
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/7] media: iris: decoder state and teardown fixes
Date: Tue,  8 Dec 2026 18:42:46 +0000
Message-ID: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

This series fixes problems found in the iris decoder while making
hardware video decoding usable on a Surface Pro 11 (X1E80100) with
FFmpeg's v4l2m2m decoders in mpv and Firefox.

Patch 1 returns buffers queued before STREAMON in the QUEUED state when
the instance is in error. Today they end up on the done list from
start_streaming(), vb2 warns, and the next STREAMON adds the same buffer
to the done list again.

Patch 2 queues V4L2_EVENT_EOS only at the end of a drain, not with the
LAST buffer that completes a source change after a seek. Clients that
honour the event stopped playback after seeking.

Patches 3 and 4 fix a deadlock: iris_core_deinit() and iris_pm_suspend()
hold core->lock while iris_vpu_power_off() waits in disable_irq() for the
threaded interrupt handler, which needs core->lock. The deinit case was
hit twice while unloading the module (a task stuck in D state; the
system had to be rebooted with SysRq). The runtime suspend case was found
by reading the code and was not reproduced.

Patches 5 to 7 make the source change and drain sequences follow
Documentation/userspace-api/media/v4l/dev-decoder.rst: restarting CAPTURE
completes a source change even if the firmware never sent PSC_LAST (it
does not for VP9 and AV1 after a seek on this platform), restarting
OUTPUT aborts a pending source change or drain and resumes decoding, and
a CAPTURE buffer that carries a stale LAST flag is returned instead of
being lost.

Testing, on a Surface Pro 11 (X1E80100, HFI gen2), with the same changes
applied to a 7.3.8 based kernel:
- mpv, 40 consecutive seeks (keyframe and exact): H.264, HEVC, VP9 and
  AV1 (1080p) 40/40; playback across the loop point;
- Firefox, 12 seeks and a loop: H.264, HEVC, VP9, AV1 (1080p) 12/12;
- decoded frames identical to software decoding (timestamps and md5,
  120 frames per codec) with patches 1-4;
- with patches 1-4: s2idle suspend and resume while decoding, paused
  and idle (9 cycles), and 20 runtime suspend/resume cycles of the core
  after decoding; patches 5-7 have not been through suspend yet;
- this series builds without warnings with W=1 on media-committers next
  (arm64 cross build); it was not booted on that tree.

Not done:
- only X1E80100 (HFI gen2) was tested; the gen1 paths touched by
  patch 6 (SM8250) were not tested;
- patches 5-7 bring no visible change with FFmpeg, which already works
  around these sequences; they were tested for regressions only;
- an AV1 720p stream still hangs on seek: after CAPTURE is restarted the
  firmware does not report the source change. Not addressed here.

The problems were traced, and these patches and messages written, with
the help of an AI coding assistant (Claude) working on the device: it
used dynamic debug, kprobes, ftrace and strace of the FFmpeg decoders,
and ran the tests above. I reviewed the changes and the results.

Ramon Jesus Miranda (7):
  media: iris: return pre-queued buffers as QUEUED when the instance is
    in error
  media: iris: send V4L2_EVENT_EOS only at the end of a drain
  media: iris: do not wait for the interrupt thread with core->lock held
  media: iris: do not wait for the interrupt thread with core->lock held
    in runtime suspend
  media: iris: complete a source change when CAPTURE is restarted
    without LAST
  media: iris: abort a pending source change or drain when OUTPUT is
    restarted
  media: iris: do not lose a CAPTURE buffer that carries a stale LAST
    flag

 .../media/platform/qcom/iris/iris_buffer.c    |  4 +-
 .../media/platform/qcom/iris/iris_common.c    | 65 ++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_core.c  |  9 +++
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 +++++++----
 drivers/media/platform/qcom/iris/iris_probe.c |  9 +++
 drivers/media/platform/qcom/iris/iris_vb2.c   | 12 +++-
 6 files changed, 121 insertions(+), 17 deletions(-)

-- 
2.43.0

